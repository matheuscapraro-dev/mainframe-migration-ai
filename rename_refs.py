import os
import shutil

refs_dir = r"c:\Users\Matheus Capraro\Documents\UTFPR - Mestrado Computação Aplicada\mainframe-migration-ai\references"

# Mapping: original filename -> (type_code, new_filename)
# ART = Artigo (journal article)
# CNF = Conferência (conference/workshop paper)
# RPT = Relatório técnico (technical report/preprint)
# REV = Revisão (review article)

renames = {
    "20250114160818_MGE-2025-1-078.1.pdf": 
        ("ART", "ART - Adepoju et al 2024 - Framework for Migrating Legacy Systems to Next-Gen Data Architectures.pdf"),
    
    "A LARGE LANGUAGE MODEL FOR MAINFRAME MODERNIZATION.pdf": 
        ("RPT", "RPT - Dau et al 2024 - XMainframe A Large Language Model for Mainframe Modernization.pdf"),
    
    "AI modernization of systems.pdf": 
        ("ART", "ART - Agentic AI Modernization Orchestrated Multi-Agent LLM Framework.pdf"),
    
    "AIDriven Mainframe Modernization Unlocking Legacy Data for Cloud.pdf": 
        ("ART", "ART - Khandelwal 2025 - AI-Driven Mainframe Modernization Unlocking Legacy Data for Cloud Analytics.pdf"),
    
    "A_Survey_on_Microservices_Architecture_Principles_Patterns_and_Migration_Challenges.pdf": 
        ("ART", "ART - Velepucha Flores 2023 - Survey on Microservices Architecture Principles Patterns and Migration.pdf"),
    
    "Code Reborn AI-Driven Legacy Systems Modernization from COBOL to.pdf": 
        ("ART", "ART - Bandarupalli 2025 - Code Reborn AI-Driven Legacy Systems Modernization COBOL to Java.pdf"),
    
    "Developing_legacy_system_migration_metho.pdf": 
        ("ART", "ART - De Lucia et al 2008 - Developing Legacy System Migration Methods and Tools.pdf"),
    
    "HumanAI Collaboration in the Modernization.pdf": 
        ("ART", "ART - Melo Polonia Teixeira 2025 - Human-AI Collaboration Modernization COBOL Legacy Systems DOGE.pdf"),
    
    "Integrating Artificial Intelligence with.pdf": 
        ("ART", "ART - Singh 2025 - Integrating AI with Legacy Systems Challenges and Strategic Considerations.pdf"),
    
    "Levaraging LLM for code tranalation and software development.pdf": 
        ("ART", "ART - Leveraging LLMs for Code Translation and Software Development Scientific Computing.pdf"),
    
    "Leveraging_LLMs_for_Legacy_Code_Modernization_Evaluation_of_LLM-Generated_Documentation.pdf": 
        ("CNF", "CNF - Diggs et al 2025 - Leveraging LLMs for Legacy Code Modernization LLM-Generated Documentation.pdf"),
    
    "MDRE-LLM_A_Tool_for_Analyzing_and_Applying_LLMs_in_Software_Reverse_Engineering.pdf": 
        ("CNF", "CNF - Boronat Mustafa 2025 - MDRE-LLM Tool for Analyzing LLMs in Software Reverse Engineering.pdf"),
    
    "Microservices Migration in Industry.pdf": 
        ("CNF", "CNF - Fritzsch et al 2019 - Microservices Migration in Industry Intentions Strategies Challenges.pdf"),
    
    "MoDisco A model driven reverse engineering framework.pdf": 
        ("ART", "ART - Bruneliere et al 2014 - MoDisco A Model Driven Reverse Engineering Framework.pdf"),
    
    "Ponnusamy1642023AJRCOS108612 (1).pdf": 
        ("ART", "ART - Ponnusamy Eswararaj 2023 - Navigating Modernization Legacy Applications and Data (copy).pdf"),
    
    "Ponnusamy1642023AJRCOS108612.pdf": 
        ("ART", "ART - Ponnusamy Eswararaj 2023 - Navigating Modernization Legacy Applications and Data.pdf"),
    
    "s44163-023-00089-x (1).pdf": 
        ("ART", "ART - Elahi et al 2023 - Comprehensive Review AI Techniques Industrial Equipment Lifecycle (copy).pdf"),
    
    "s44163-023-00089-x.pdf": 
        ("ART", "ART - Elahi et al 2023 - Comprehensive Review AI Techniques Industrial Equipment Lifecycle.pdf"),
    
    "Strategies+and+Methods+for+Cloud+Migration.pdf": 
        ("ART", "ART - Zhao Zhou 2014 - Strategies and Methods for Cloud Migration.pdf"),
    
    "Type-migrating C-to-Rust translation using a large language model.pdf": 
        ("ART", "ART - Hong Ryu 2025 - Type-Migrating C-to-Rust Translation Using a Large Language Model.pdf"),
    
    "Unified modeling language code generation from diagram images using.pdf": 
        ("ART", "ART - Bates et al 2025 - UML Code Generation from Diagram Images Using Multimodal LLMs.pdf"),
    
    "legacyinfosys_directions.pdf": 
        ("ART", "ART - Bisbal et al 1999 - Legacy Information Systems Issues and Directions.pdf"),
}

print(f"Found {len(os.listdir(refs_dir))} files in references/")
print(f"Have {len(renames)} renames planned\n")

for old_name, (type_code, new_name) in sorted(renames.items()):
    old_path = os.path.join(refs_dir, old_name)
    new_path = os.path.join(refs_dir, new_name)
    if os.path.exists(old_path):
        os.rename(old_path, new_path)
        print(f"OK  {type_code}: {old_name}")
        print(f"  -> {new_name}")
    else:
        print(f"MISS: {old_name}")

print("\nDone! Final contents:")
for f in sorted(os.listdir(refs_dir)):
    print(f"  {f}")
