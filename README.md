# 🪦 Side Project Gravestone Gardener

> Curates a cemetery of repos that died after README.md

## 📖 Overview

The Side Project Gravestone Gardener is a blockchain-based memorial system that immortalizes abandoned software projects on the Stacks blockchain. This innovative platform serves as a digital cemetery where developers can honor their unfinished projects, track their coding journey, and learn from the collective graveyard of ambitions.

## 🎯 Purpose

Every developer has experienced it: the burst of inspiration, the quick README creation, followed by... silence. Instead of letting these projects fade into obscurity, the Gravestone Gardener transforms them into valuable learning experiences and permanent records on the blockchain.

## 🏗️ System Architecture

The system consists of two main smart contracts working in harmony:

### 1. **Scope Creep Weather Station**
- **Purpose**: Forecasts when 'MVP' turns into 'rewrite the internet'
- **Features**:
  - Project complexity tracking
  - Scope expansion detection
  - Warning systems for feature creep
  - Timeline prediction algorithms
  - Resource allocation monitoring

### 2. **Todo List Fossilizer**
- **Purpose**: Preserves extinct tasks in amber-styled checkboxes
- **Features**:
  - Permanent task preservation
  - Historical task analysis
  - Completion pattern recognition
  - Digital archeology tools
  - Legacy project restoration

## 🔧 Technical Stack

- **Blockchain**: Stacks (STX)
- **Smart Contract Language**: Clarity
- **Development Framework**: Clarinet
- **Testing**: Vitest
- **Type Checking**: TypeScript

## 📁 Project Structure

```
Side-Project-Gravestone-Gardener/
├── contracts/
│   ├── scope-creep-weather-station.clar
│   └── todo-list-fossilizer.clar
├── tests/
│   ├── scope-creep-weather-station_test.ts
│   └── todo-list-fossilizer_test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
├── tsconfig.json
├── vitest.config.js
└── README.md
```

## 🚀 Quick Start

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet)
- [Node.js](https://nodejs.org/) (v16 or higher)
- [Stacks Wallet](https://www.hiro.so/wallet)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/aminuumubarak-bit/Side-Project-Gravestone-Gardener.git
cd Side-Project-Gravestone-Gardener
```

2. Install dependencies:
```bash
npm install
```

3. Run syntax check:
```bash
clarinet check
```

4. Run tests:
```bash
npm test
```

## 🎮 Usage

### Deploying a Contract

```bash
clarinet deploy --testnet
```

### Running Local Development

```bash
clarinet console
```

### Testing Contracts

```bash
clarinet test
```

## 📊 Smart Contract Features

### Scope Creep Weather Station

**Core Functions:**
- `create-project`: Initialize a new project with baseline metrics
- `track-feature`: Add new features and monitor scope expansion  
- `predict-timeline`: Calculate project completion estimates
- `issue-warning`: Alert when scope creep reaches critical levels
- `analyze-complexity`: Deep dive into project complexity metrics

**Data Structures:**
- Project registry with metadata
- Feature tracking system
- Timeline prediction models
- Warning threshold configurations

### Todo List Fossilizer

**Core Functions:**
- `preserve-task`: Permanently store completed/abandoned tasks
- `create-fossil`: Transform task lists into blockchain artifacts
- `analyze-patterns`: Study historical completion patterns
- `restore-legacy`: Revive abandoned project structures
- `generate-insights`: Extract learning from fossilized data

**Data Structures:**
- Task preservation system
- Historical pattern database
- Legacy project registry
- Insight generation engine

## 🔒 Security Features

- **Access Control**: Role-based permissions system
- **Data Validation**: Comprehensive input sanitization
- **State Management**: Atomic transaction processing
- **Error Handling**: Graceful failure mechanisms

## 🧪 Testing

The project includes comprehensive test suites for both contracts:

```bash
# Run all tests
npm test

# Run specific contract tests
npm test scope-creep-weather-station
npm test todo-list-fossilizer

# Run with coverage
npm run test:coverage
```

## 📈 Monitoring & Analytics

- Real-time project health monitoring
- Scope creep trend analysis
- Developer productivity insights
- Historical project comparison tools

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🌟 Acknowledgments

- Inspired by every developer who ever wrote "TODO: Implement this later"
- Built with love for the graveyard of good intentions
- Dedicated to projects that lived fast and died young

## 📞 Support

- **Documentation**: [Wiki](../../wiki)
- **Issues**: [GitHub Issues](../../issues)
- **Discussions**: [GitHub Discussions](../../discussions)

---

*"In memory of all the side projects that never saw production"* 🪦