
pragma solidity ^0.8.28;

contract StudentRegistry {
    struct Student {
        string name;
        uint256 studentId;
        bool enrolled;
    }

    mapping(address => Student) public students;
    uint256 public nextStudentId;

    event Registered(address indexed studentAddress, string name, uint256 studentId);
    event Graduated(address indexed studentAddress, uint256 studentId);

    modifier onlyRegistered() {
        require(students[msg.sender].enrolled, "Student not registered");
        _;
    }

    modifier onlyNotRegistered() {
        require(!students[msg.sender].enrolled, "Student already registered");
        _;
    }

    function register(string memory name) public onlyNotRegistered {
        students[msg.sender] = Student(name, nextStudentId, true);
        emit Registered(msg.sender, name, nextStudentId);
        nextStudentId++;
    }

    function graduate() public onlyRegistered {
        students[msg.sender].enrolled = false;
        emit Graduated(msg.sender, students[msg.sender].studentId);
    }

    function getStudent(address studentAddress) public view returns (Student memory) {
        return students[studentAddress];
    }
}