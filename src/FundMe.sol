
pragma solidity ^0.8.18;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol"; 
import {PriceConverter} from "./PriceConverter.sol";
error NotOwner();


contract FundMe {
    using PriceConverter for uint256;
    mapping(address => uint256) public fundtoAddress;
    address[] public Funders; 

    address public i_owner;

    uint256 public balance;

    uint256 public constant MINIMUM_USD = 5 * 10 ** 10;

    address pricefeedaddress;

    constructor(address _chainAddress){
        i_owner = msg.sender;
        pricefeedaddress = _chainAddress;
    }


    function addFund() public payable{
        require(msg.value.getConversionRate(pricefeedaddress) >= MINIMUM_USD,"you need to send more money");
        fundtoAddress[msg.sender] += msg.value;
        Funders.push(msg.sender);

    }


    function checkBalance() public{
        balance = address(this).balance;

    }

  function getVersion() public view returns (uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(pricefeedaddress);
        return priceFeed.version();
    }

    modifier onlyOwner(){
        if (msg.sender != i_owner) revert NotOwner();
        _;
    }

    function removeFund() public onlyOwner {
        for(uint256 index = 0; index < Funders.length; index++){
            address funder = Funders[index];
            fundtoAddress[funder] = 0;
        }
        Funders = new address[](0);
        // tansfer money

        payable(msg.sender).transfer(address(this).balance);


        //cal
        (bool callSuccess,) =payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess,"call failed");

    }
}