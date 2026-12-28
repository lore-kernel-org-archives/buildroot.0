Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F38606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CYtYQEFM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=CTnYIBDH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86F8280BAA;
	Mon, 28 Dec 2026 09:45:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E55QDryLDrqR; Mon, 28 Dec 2026 09:45:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5046C80B8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451139;
	b=Ea6q9ktUr7Ye6L4p9kRfHLzhaEvrLO9J22eccUXXPN1UY62cP4Ht7nZsqjyKjcIv2GSq
	 wmiOb3XsOTTwc+v8nHdzDJXRNHihHV/VvaA9vzLiXmLdQDweo+dLHPIAjn2eIJzUUFBPv
	 KhOD6wJxQpaVWLpQkL/LSpbsbkMvpqmuW9UHv/K+eIuktFa5lrYnrpYk8j5uiKasu3/po
	 58vOh7RZjajE7Bj0xNVxpypT/bMLidcdCgNeL6r7G7abENRgOiRaGZ+7oDkqeDfwnfMIh
	 HXDeyPI1JwJ2SUjz10kX4n8ZkGc9h8z/3BBKJVqvm2oC/cc1MbyMf9Q1kOuwb0w9mWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:Received:Received:
	 MIME-Version:From:To:CC:In-Reply-To:References:Date:Message-ID:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sVqcttNqJrX5Lvd1W8jg+LunGmVICLUvht/DYAjC+2g=;
	b=gKaqZLkULQaVQCY7nzZKnrqwtO1jJXbdV++6ecmTHZAL6BjgZzM0VHV3NAr0HBEowdSY
	 JhTzVmkvFWtOFgm6sILACAUpTu90GIPEpC1gvjFooEjaz5k2mdbQdLbVezLEQWOAKw9dJ
	 pldtJ0u8gtFrJi4L7FF6bJ6TOkNeV8QnRvfzIWOm6C6tI4kC/0ucoBT8OrOq3CRa6sTgC
	 WeiVHc8cuPpyAj3jQZy0EcihAPTaEu6beM2KqYtggZPIL5z3WN2TTmqxBro8Rzc9MyChe
	 o6Cc6b3Tb0XrhYEYAfdl7dj/JvwDPMvDi1b0OqzctDxV0jwIMRx037HLUGwea8CK2uQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451139;
	bh=sVqcttNqJrX5Lvd1W8jg+LunGmVICLUvht/DYAjC+2g=;
	h=From:To:CC:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CYtYQEFMfEzUv32PLl2OIhtXbiBQRX8y4YIKh0Vb+VTGTOEietwGmSrXYwJcEMLEA
	 aPvrg4A7BRv1Q6tN7O9HAORO29SWPwBN2aPHKjLzLugwo9BX41PdEqIKNOVMuT6Qrl
	 0jup7aXfi0WYZ64OyzX+PsLf91Ch36Yg2Zm6y+94XnFZBS16vessllgnK/6YFKK2gV
	 y564oyyoZyvMyyw80s5v+ijDu/j8ffSDKzbD8mQvQzirMZb3XfmB/9+c5V/aRh8NsE
	 SkFqzIQ3o1FyVIXbYqcoF8N6W4FpyK8iWvqQQmlEmE6GqD3CdMlSH8r9VA5BmjZiAb
	 bFJrIPjVwqdPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5046C80B8F;
	Mon, 28 Dec 2026 09:45:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A5AB1A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7C1E140525
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GQL0VKu3-4xq for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 88B004051F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=kanak.shilledar@axis.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256
 header.s=selector1 header.b=CTnYIBDH
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88B004051F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X/dCrR7WDwMKle/ZYqS+v1pVvrSACekEBiQdVJrhaxw=;
 b=CTnYIBDHf9GiGYiNN444eC3Qmwdo4SSMUiZB/07H090zMmF7HbTqPbZDUYRF17cxE1+8kWyCTV7VCrGCIXKGgGZgcKH/4Zp/kuqLS4r1dxffG00ZA/3fCWGFY4763OFCvoV0f+pEq8FBAvlIUySoxRVbzv3kKAJxmq9S034eWEw=
Received: from DUZPR01CA0228.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::23) by MMZPR02MB12405.eurprd02.prod.outlook.com
 (2603:10a6:190:110::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:45:27 +0000
Received: from DU2PEPF00028D06.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::9f) by DUZPR01CA0228.outlook.office365.com
 (2603:10a6:10:4b4::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:45:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028D06.mail.protection.outlook.com (10.167.242.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Mon, 28 Dec 2026 09:45:27 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 28 Dec
 2026 10:45:27 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 28 Dec
 2026 10:45:27 +0100
Received: from se-intmail02x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:45:27 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com
 [10.133.4.42])
 by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2CCA42CD1;
 Mon, 28 Dec 2026 10:45:27 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
 id 1FB8C305C427; Mon, 28 Dec 2026 10:45:27 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
CC: <buildroot@buildroot.org>, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>, "Kanak
 Shilledar" <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>, Damien Le Moal
 <dlemoal@kernel.org>, Michel Stempin <michel.stempin@wanadoo.fr>, Jagan Teki
 <jagan@amarulasolutions.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Giulio Benetti
 <giulio.benetti@benettiengineering.com>, Fabio Estevam <festevam@gmail.com>,
 Bert Outtier <outtierbert@gmail.com>
In-Reply-To: <20261226182332.679010-17-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-17-angelo.compagnucci@gmail.com>
Date: Mon, 28 Dec 2026 10:44:50 +0100
Message-ID: <179845109048.2639546.12685134353803290844.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=390; i=kanaks@axis.com;
 h=from:subject:message-id; bh=eFr0jDk79PZzca3jTwmJ+yHIAN89pbyXQfFftG7xzRw=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg20t8svSTTQHJnel/rrRuSCjOj7DXktk4o+mKz6crBQ
 BOHUOtTHRNZGMS4GCzFFFnOGW2P3p/8T3eOtNMlmDmsTGBDRBoYgICFgS83Ma/USMdIz1TbUM8Q
 yNAxYuDiFICp/nuBkWHB0TDLuXFstyQe3Q3l7L+yTUD40TW2MGfJ/e0s57RTQ9IZ/vAwFye849r
 6pKX4QZrvhvKIEvHZZj892wJm73V4c6nGih0A
X-Developer-Key: i=kanaks@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D06:EE_|MMZPR02MB12405:EE_
X-MS-Office365-Filtering-Correlation-Id: 19be394f-7271-439a-4d78-08df64c74ddc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|7416014|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: 563JgT7mvqWrXpL0k40TMqS/LvZh3EnD2fS1F7mci7b/s8FgyCeL0jYhqKuZ+94ixBBXO88nfUL5aSuin/9T6Ay9sS6r+f2yy+4eV28iB0gU6dl64dHpGSIZEq9eGS+EDZ6Cb1+m02ZQZ3rSMFK2Pet4xxb3H5F3pjsoOCIwx44NR6UT2KEMqVUTv/28DusyddYOZ9SmPn2UvvxSRnD8G9/FGSQVNAOVe6KMrfM/IrVnJ2pSgAkThaPkOY2w6BtenG1nHQWb82h/JGwryU5NK/HHQknL51H6XnSV/e4Ct55Vifafp5dbrs7ftnEFWbKTsjpZXznOjOGeAR9Mjaml2r9EZK8ln0w0DfiKQYUHMrzdS+CBBJ80rP1zI7DaoqYH7aUN5ry7PlrYqFB/pbIcwkRpEuWAW7nGzHfq2be5QxgILigBKiEqnNYP8f0nN+1uER9ryIArv53k3Q0GZBFwE/SjZtsAnTyLfT/Yeha+ubuOdwAj72q0HoQk0XLzZDMs+trI4zMY9rqo1L/oTcRT8ZqLKvs7zanWojyAlMkIAtUUen7oFJP5TF9/FfT4dSXDuAFER+oQFRPT4hpJSwzUzbP/NlJa8hwGNGzGYk9wAf/EU1NZwB2oOeYr7v7Gr4xB+HG4Vvimkg/71oPuv33VLDFJV/QaE5okJcYTCfGCmBk6AgE64w3XCgTd22TQTh+oUxe/ynnBkNGlVOZKDL3hzoWskMddsC46p3HncZIxZ3HSN3lClT5e92I7PGmz9xSxWvmb9qy+4iWnsOi7qLSOag==
X-Forefront-Antispam-Report: CIP:195.60.68.100; CTRY:SE; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.axis.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PHi+49gD06WEEt8FGH7JOC+D6+c+1Bg9HCPuK6OM+l0UaZ0C5wwiE2mMmC9doG+J+H4kfVxd/DnQojk9MGbkK4IOqg5IwOSOo9MpC4bDcObAH5qRsaFqyx0n/enYksTBDo9WgetvpBjOXsphe9FslZAkREuqfIcwoLte5MAJBS3aFX1F1K5UxcG5tEDI+qEj/iRY2q3gDKdk7Tyh89oLAM1sGBO91oNiCZnZntQzWs0/4df50sBap8oim+xVgX73YY24iYsADi0UQxbyHoKdyBgHOJLpNfYEGLn+djNngoQcb3w3gvrePCPTKcfMPuHPUM/pXkHNU/FBQce1fORfO/w6kSX7+zkbLV6NiM786zyuQp5jZw/meorBVlB8wW+cQxkbrizMnfxikho+NEdC559vTXjqf9GKD1C2FG0r+tc6sH/L5wb1Vj/UkfGkmkq0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:45:27.6939 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19be394f-7271-439a-4d78-08df64c74ddc
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af; Ip=[195.60.68.100];
 Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D06.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR02MB12405
Subject: Re: [Buildroot] [PATCH v2 17/19] configs/sipeed_licheepi_4a: use
 common Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 19:23:30 +0100, Angelo Compagnucci <angelo.compagnucci@gmail.com> wrote:
> The defconfig has wpa_supplicant and the firmware, but no Wi-Fi driver.
> 
> Enable the driver of the RTL8723DS, use mdev to load it at boot, and use
> the common Wi-Fi setup described in the manual.

Tested-by: Kanak Shilledar <kanaks@axis.com>

-- 
Kanak Shilledar <kanaks@axis.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
