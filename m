Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD84606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T0q4QdxQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JoZA5Ncn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B31080BB0;
	Mon, 28 Dec 2026 09:45:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 41N7NBGwHzee; Mon, 28 Dec 2026 09:45:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9998580B7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451141;
	b=HfAoQzUuBednEEJhngrquWRpgDxzrzSYwdZhTKiYyOQ182NglMg9Xd5juD+/o6UESuh+
	 UJ6dnZc5j9bIbXOqvFqvMniNnNV/QwbgIKRVqzzlfSS0l/qsrD8CPviKiCgGCDaIBKLcv
	 VYoPHskPP4sLCls/Cxg/LhiFso4WsEAIZ05dxC5eNax7xEGlV0kz+l3NX3KOjJSpDRDvJ
	 oD4eC6pwbVpCqzUMEkN596BXZwzUwR3TVZgAmaRKhKcBB4Ql9e0v67TH0cviZ5oJusXOJ
	 RNLDv+geW6Yv4aPnj//Zh1NAMJeOtAPHaiYu5SZ+O5F7elW8J7l7nrsTIefQUAMkA7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:Received:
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
	bh=kWM3ajs9kgNTeqfXoOO32O7c64R4XJoR/KEc1UloDnU=;
	b=oDhzahKiENKFhRL9b6YcmBZmLpGhHc8VxtubBkzoNEzoeeFIluUPI1ppp+Ye5jfktH5e
	 xcxiC/Di8d6gBzEL7GbZHwDF+mFroKgotKSL8kgHk0HKVJy7wCFIqjrzHB8OJYAqB4Fh8
	 RugtQH7MAE8CNTH5/VuOF788yak6fdXTxDa4uCOZ4DEc7M9ZFBY39aps+DbYubNpBd5mB
	 k8cco+AHk+Q4cXyPos3OKfwnpkxOvJl6kcTQ8wOyrMToihjL3V2VIX/FJTIDC4lRHx0Lq
	 baQMZ+6pCHozM5JJj8vxjq7x/AhXypZQAgmGkH5Hi7/w1QfqcLvF2zHs1wwPnvHmTDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451141;
	bh=kWM3ajs9kgNTeqfXoOO32O7c64R4XJoR/KEc1UloDnU=;
	h=From:To:CC:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T0q4QdxQ7kNUw4FybL+JtqbE7IBRDOVtXr0lRV+OlOiGXre9qI6d6beUt4koVCyzE
	 qMkDmkT9O4CNqp/8JOeHlfLg0mWUvU730KWfhnuy+PJ1MVdprezY9b8NzpghCbkPPp
	 Wef4GoXSE2rWhj9wJMnNSjleSQOYofsj+9ljVKHiIu3eklUsaaYNr3whdwDv5mXicS
	 Sc4//4YNFFsOUIxFP6f9MQ3GfEU2YkhlVxdaEhi2HJmpE2h2n+8yrJkOhfzJWwZE6N
	 93Z+gep/oOBkKeLIPnmV4yArpThckwbgcQ5tK1S1cgkZiwkO9w4oWMolGr+TXYQw/O
	 YZjpNpXMUA4Mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9998580B7D;
	Mon, 28 Dec 2026 09:45:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9BB41A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 907336060E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jczbt0PWTGnl for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88DCD605EC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=kanak.shilledar@axis.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256
 header.s=selector1 header.b=JoZA5Ncn
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 88DCD605EC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wFQ/iR5nCcTcZ4L/pswGMfzlDZmMIN/gxhAH6nDB8Y0=;
 b=JoZA5NcnZ/mylwCX0AF9Ah+YloVsudtn6DhkjA4nL1f3PgaJNAI88olFnZAcc7WJOo0Bc1dLIDN1s/FvMe9sOKi8YFA8XMTBFe7U0qd/XXDgfO18frcHuw+NTGkXM2ACAhwAMPJJjH3O0zMpHNnabLqYbsqcQr0yFhy+M5TOJA0=
Received: from WA0P291CA0018.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::15) by
 VI0PR02MB12465.eurprd02.prod.outlook.com (2603:10a6:800:346::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:45:28 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com
 (2603:10a6:1d0:1:cafe::aa) by WA0P291CA0018.outlook.office365.com
 (2603:10a6:1d0:1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:45:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:45:28 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:45:27 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:45:27 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com
 [10.133.4.42])
 by se-intmail01x.se.axis.com (Postfix) with ESMTP id 339EC400D;
 Mon, 28 Dec 2026 10:45:27 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
 id 1F7A1305C425; Mon, 28 Dec 2026 10:45:27 +0100 (CET)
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
In-Reply-To: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-16-angelo.compagnucci@gmail.com>
Date: Mon, 28 Dec 2026 10:44:50 +0100
Message-ID: <179845109047.2639546.12618534043045721655.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=267; i=kanaks@axis.com;
 h=from:subject:message-id; bh=KNavd1DuW3/syLzdsLTlooUBx508ft6eoM2D7ZehaG0=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg20t/w+N17ZsbwCTskPR0u9Ja/1/tc92RqcT03F/tn5
 01RLuITOiayMIhxMViKKbKcM9oevT/5n+4caadLMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU71Jn+GvFHP1jVgGj1TdO78ln9xOn7dPPLIzZruDg3+s8+u9G8/9ZGRYsXKmNNf
 E/CXbFVz5NSd5XOXaU6ZfKXfmTsf5NRPPnWRiAQA=
X-Developer-Key: i=kanaks@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D3:EE_|VI0PR02MB12465:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d8ce465-e1e5-4489-5b92-08df64c74e38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: IZcecf5NNz/mQcVyfgRjsMYQDcpL95Pjp7T5L5NEK+zoGF4pmO5yNO9A655kynW6DWQe1KzAGFIJ6jA7MnQ9uDJpj0+VyzCLdNMCa63q61Atxb+ikB72769OuVfeFY5ejVzM1RjfjDj+OfnGDKpnpUEN0yQTFU88OM2k1w5WgH6/ZK6aJijkTUtwA5+W+fK9RcR73f1FUzgP+MhhiHBfE+t5/G8SY8NG/BQVdz1WRoOaA+7u1mi3K83M8ncE+hTcAuWP2B0BFTKLO37hPkrcaBxgia5y9ZAVmU9ugdonCCbIq0c+OGlRQ2+fyUkRhEBezOLgcAwa1+5mXNLPHp1+KRJyGpfABWcqt7PhyZGnk29J6RFPjjFTOmHQPDi6ehdaKnym1v8DqYsf5EBDejC1lpgtrEVgmyU1ZGXREX5B3zcuz9HUueABkWwKh371a0eaxc9FwjtmcOBt6kbER/uxucy1NGmUtvyPCgnwzDKPnFN8jmIp5psl0jp5Nz2OsnafYa0qOrclepnBUiJG4VXbdUrSIZl8w40gF8TVqzOCE1IDvwwe45aVWHq5ezojFSdLLpC8JGmSaLFXqWdl7uKURk9Nx+SI9BXdn9ehvkGj5o/qc8r5eCXubgWJlT5QP26u52GU15M5liytzsHVbTA/78NRC66aG/SZ3fAKsurSLiarO+KyR+ANlKpOO/Ru7CSqEV282mSFVlKETwvBNMwWUxyEaV3fFtFrzef8XaQOGUs+OEMV53EfhhCYhAFF4N2c
X-Forefront-Antispam-Report: CIP:195.60.68.100; CTRY:SE; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.axis.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yTQgLUEHBd98/OVYpLbIhNHaDOlEuG/XkNUSvmHwWWrdC+Elq6Hoox5Jv0HIgDp6R/o6uqKyn5aN8OfuSHeHP2o7xt5RyANGLzH0ToECbkzlFp1IGXmvImL0vlB0FiZllU7xcToCjqVYamjD0SIES9NrJeEarb5ssSz3eHO5IPDUsvBO55NGi6FmbT1pVzINf+wlkINzRRrgNdu6SGghkqWLFxYMvYT9yFAEoVQdeDV7lsQVhT8o5TXBTBmdOPvKvs3AOEU5eLndQXhxpG/CFHEmkFPSjxMQ/e9eh3/DkSABx/NGZC87T/X0ETfugj+0wKG0YpJ/dG5qQlD3PAlFeGSX7nvqrpVRydh2BjGclmOgcNsGXRuAlpfrgmkMUi4gQqJgKn9n4oxEK9NPccUqV3tHhjQoAsmlidsb+sSz7qLJB8kA7ozLiGXteFqcl5zh
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:45:28.2991 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d8ce465-e1e5-4489-5b92-08df64c74e38
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af; Ip=[195.60.68.100];
 Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB12465
Subject: Re: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump
 Linux to 7.3.11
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

On Sat, 26 Dec 2026 19:23:29 +0100, Angelo Compagnucci <angelo.compagnucci@gmail.com> wrote:
> Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
> board.

Tested-by: Kanak Shilledar <kanaks@axis.com>

-- 
Kanak Shilledar <kanaks@axis.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
