Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFC4606A699
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BPIa2c69;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bimrbkh/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F314081E92;
	Thu, 10 Dec 2026 11:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SV7rmh66jU0d; Thu, 10 Dec 2026 11:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2921F81EF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903607;
	b=SZOaadWDxWGCVAT7I52QTjJRZINJGt5/0tOlYnro5mnmS67ZY57y5AahxmTt4Hpp/XfY
	 RrjqkpXk74f2462JFOnhSYYf8t8LCcCiDLo3lpBbIOO/njDQoOlT6g9SrLlh9JO7XxEPW
	 rVE4lVD6zjw9SD2C07apQul10hU8SL7uhgYGvUZ6BWVhzEi1BJ5VOn6ty5kl0EFjely3p
	 zq1K4irKAIZbamLp+4aaG7Fx0YSaSvaggS//Hj3msKLL/jxr1muUI2grPQZPhdbpZD80S
	 TWRyI7jiYZ6jhjCBgaUvJ17ktswK83hgRubYqJObuQvE2NBNKdLrHH2veUxxVHEPAsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9EP217ZhsCd9FMRsbNmJXzo3kCP6bMOr7ZLCJeNuUYU=;
	b=nR7nnVrmFddttQ9/XJghc7ThWkAEIu8xrNcOGSq2msdH2QhBgPSaScus2qJFdhWtfcoV
	 hgINoJ02A6bgbiIFSTy9hXYLcWigOZFkI/tjuv3BkiFcmBqpkrLCFRnu90fosCVH0ToPF
	 EwW47usN+FMWFiJVjiCA41RK3VBH+fBTCT/rCOTupqOM6dLMl2HiPMLm8yZp0Ii8n1RwR
	 uS+e8ffYAhEBfsf6SSgPRKAziMLvgVW0Ui5i+DlWgADijSYcxH6TcvvX8FCFH5e3eG1w9
	 XvmiNJ7Ylyl7sMTvf86LituzWMXyoTHwADjEXje/l81yhKTw/7UFA71keRuZqlDqTPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796903607;
	bh=9EP217ZhsCd9FMRsbNmJXzo3kCP6bMOr7ZLCJeNuUYU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BPIa2c69eD1ixHA38qOfw6Q9iA/GhePUdY80j7Seaga5EKPyrmF3FMw/w2m2zks5/
	 kBxRl56bRPCoF4Hlje+mTHRUkAMnQHIZrVUEAV/ELoDTI1z0S1z3L9ONrImz+Q9eCp
	 8RHWEECMQKdyDyFEG/fgb+avRkpJWPnfxYYhygLmXMfpyGvJrKBH/pVIgf5S65EYRo
	 +2OepZvWJUcBfefm/ryisoG2SOaEAoQJXYWuUZRC66i1ZTvMaWZk5sLMhestvKngtn
	 py/O7AYplO3FKELKIJQXNTL0grrg7+4eXr9IUUSoEsUG5KKWppIRB50sbR22wkREZo
	 qZpJ0+pdIR/dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2921F81EF3;
	Thu, 10 Dec 2026 11:53:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D4B0B2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 98FDA60616
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HpCpk9EmM3R9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD983605E5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=radu.pascale@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=bimrbkh/
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD983605E5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8gFyIn8G1T9OW3V5vlVNaQSLdvPD88iQn3gsfEDe/EQ=;
 b=bimrbkh/+gVSBjbmQicKRbK31nSb4lyoVhRniFbEZWzWqecRaLsCKmBFUlSbwaFSuG4XOWdl/gVMglEW7KtzH0M6jvS8e8pYmAZ01odfH4eiGvS1MGKNdOgLhhrqT2d+P29lopHQx9q1RmqYsY5fwxFBKbJ+IL14c6WvdvJNPkFMuQGioblg5j955fxOLIZrx5h2jLxTfVyysuBuw2T2EuKPJc7+PxNOjiqDQTVwUoZ28xlUqEAsl0xL694gImUdCkD/p5lLYj+ne7N9C9TVffDbOOZypz/5cPyIyRkdOLbYDPiRKpFyyXv2oC0o00/Ymi7WmCwZOmTy+DlY609fag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by PA3PR04MB11249.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 11:53:18 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:53:18 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>,
 Radu Pascale <radu.pascale@nxp.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Thu, 10 Dec 2026 13:54:22 +0200
Message-ID: <20261210115423.1284837-4-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115423.1284837-1-radu.pascale@nxp.com>
References: <20261210115423.1284837-1-radu.pascale@nxp.com>
X-ClientProxiedBy: AM0PR02CA0171.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e::8) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|PA3PR04MB11249:EE_
X-MS-PublicTrafficType: Email
client-request-id: 09cc3a1e-2632-400e-941c-c0c34f2296e4
request-id: 4559b59b-4f50-4881-1086-08df56b42e5b
X-MS-Office365-Filtering-Correlation-Id: 4559b59b-4f50-4881-1086-08df56b42e5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261022115727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 89v+8fvehMIHmV09bQAndXA8pAw+iysH8khq6Zg3eW1uuZ4OCeB2hbjRqVPF93kGUjIabH0kPruRBl46sMunwC0Mr7aLcBboyOJSXkE5OWno+cfI5JJtKIfhtPHefLWKQOSbynKmc7yr2b4xp+Bur6Iyj85ugEIjDWP+MjHDC0eA3Koz2esk4tVBlEbH3OCESlrQKBOAh18+qLxPyfgj5oRJn4XgqVxypKZzScRqG1rZTiqONtiW14e5/oFCiN4JZnqE0meDcJChgAxSqJgACVyd2rQu6Syv9lo6QFoHaBGbx0IIa9hgvpNpa1XJtXKUGA0u2c+i8D9h0fP9lXsj6+WeUSzHG9EH6dALBvBdQGBYqm8yLOKbSbz4hKjp7URe6Zxhcy2V9LtSBcM3dE1FCyOm8UUIZwXTmcCmLQFaKAV9Zt5+IioflE/qJQ3h+kO4GojNj8J4Po7xHIhaVb/7SOsMRGmW0AXIzDAr18FlOI7fR+LXiJb2DZTmP0PgYdYwu0cC4xwBU2+6eazSL/wHGuY4yElGIDSTPYfeBpwt7OTNb7C9bD5dVnFHZuCysd8ODRN5ePLgRfm9du5uTC1dzwBR3kRGgs9wZnkGn/Ra2HL2kUU4WOckAsnoYZcQdj5NXlknAPDfD06sDaNGVEdzBjpaad/EkXwQyA6sxp1Hszs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VfQ5y7Y9GsqIiZOpbzSaD1BZ/KhVr4YEWu9U8jeFr8ZQSRFSquxqG/o7KNcr?=
 =?us-ascii?Q?Ul0ux0xGyS/HSVGd0VxlhLDwSMhOhtGaVzD+tNJsbbjbCq0EKTql/XFgYD82?=
 =?us-ascii?Q?2zefsc7klLrZHKV8r2yPCLJs4N5PRaDeX6JDcDl/ZEsa++9f1v4GC0GO+a0z?=
 =?us-ascii?Q?jEYHWt3pQnekXoQ1U2Tp8BA1SDf6Ej3FVckuEgRGQAWVbJlQBc2qo9b6Tnvm?=
 =?us-ascii?Q?+VbWGwWiYGP+J9xfAIBi29zErzm0h0G3EBLwzqYB4BC3HjUHUbRyw0nUYsD9?=
 =?us-ascii?Q?fnCVNPNi03hsA4394vv9gG+WG5W3x3cMHZRPBY3NG88cNIfcpGd59iUKSc1d?=
 =?us-ascii?Q?IqyOdy38Hhe/xV28FufxQto2dDZRByIOeY3r/Cjz7uCIX4H7ZFM3XmxkFEvL?=
 =?us-ascii?Q?ZfcefOnAYfrMh3QaRIgZmk53BRGuozY5HZjYuY+28H0V/BLvkXvMdJsCPfVH?=
 =?us-ascii?Q?aarJQ/X0jwqh4pRW+Z5FGQvvXHqu9h/WZOvUPAq21CX2yCI+CvbVBw4d4H4Y?=
 =?us-ascii?Q?5sp8AM834Psk5ZYFE5Z0WV1RXrzB51JrWXwEw/XQdim+kkXuBk2Cvk8Ryo1R?=
 =?us-ascii?Q?C/XoFy9e/Z/aIqfyPKjvzFdy4DUdEhkhtv5RKpbgPXqIQ7hzBJoJvnuVFl19?=
 =?us-ascii?Q?p94N3bWobkKGFFnpFFD589E/6WyU4InD0HFWeJ4HFNDTsyV20sUB+vyAx7ge?=
 =?us-ascii?Q?SEwkYJOVVPaMct4K0KYYm3dq6grCi8jC1NbynsnYJbnIUWLOxEb5GdC6nbOo?=
 =?us-ascii?Q?d26+1NA+cMjiMV7U83FSOdVyX7g41UzxhJTK/X0+6fZ5IIobr81sb78cra9M?=
 =?us-ascii?Q?hUW5hPqQl+5zZGe/zBaSckn52PV9T/JuPUUkhy1Jo79wD81I12yZbBNdMwRl?=
 =?us-ascii?Q?pNfuSXuKUcTjulIcNbvp9ONxVRNcWc9xtnHmItiaX/++2nZW+FbGEp/8qLYx?=
 =?us-ascii?Q?tJLlbcJ7d/HrFdAnWEM1q8PsdvQT3KvhrF6XLGJN68xEbCXYigSeeumjzDD2?=
 =?us-ascii?Q?uaNQHXi5aZJV2l3t83DpixkWHlEcj6pA6WMHkKZ630774voisaWL2MOrGaAo?=
 =?us-ascii?Q?/XdZthhgh1HN71WQqlwHqOXThI88l3nTNKIR0do21Lzzch+9hvcEQZkt3n1w?=
 =?us-ascii?Q?XmCGQ2ks/icjpxYtxArOjpRDBsfKn3E3t8baOmLG1tgA3sYSFZ1wW2KSRA2Z?=
 =?us-ascii?Q?VBtHqEZm0Hb/wpikwNJJtcy5DYbdivnmz05nioYBI0b9Yj/8a3Aoelb3hw1m?=
 =?us-ascii?Q?VI+uqr1wWtAWonzmjR7o8WgDpWzfbAL3keX2btmWb7wNiT1h31UUZgz4juuG?=
 =?us-ascii?Q?HHr3tPKImz8YggZAQaDImN3Eqy8nc+iz8N0O9aIKsil37dXQHdBQKfcJMrIw?=
 =?us-ascii?Q?Kontzo/Hw3UFNxLNVEU6rD3CZlf/rk79pfHs2UP/QJ5/T8BziAc7BmAmNBcu?=
 =?us-ascii?Q?A4g0210/Pku/fnzcxkA6EJ2ji6jnqR6/hQpw7hAztalp0f+o13XssMz/nyUI?=
 =?us-ascii?Q?xDhOtq36/9RHOgomTurSgSZKjBl10+wMGrJFQLCK+tcvvXsncX2uoGspUi0L?=
 =?us-ascii?Q?LKN0oUzn4xJGO/cHlEt6AWbvr6MFxo13wo8ba94IfUpBKUr4Bh4ELpdcw/ZE?=
 =?us-ascii?Q?5onu6SW1EDbfstP4stDh//AX/b+YNTBBI8/zBhCpaf4n/dOY2L5gKl+ikvkH?=
 =?us-ascii?Q?Q3Aqf3MFst/1RtYO6MtnHxuhqbcRUpCakmK1w1VAodKi1jtIYBs6OgJKivVd?=
 =?us-ascii?Q?lcRPIYIrZg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4559b59b-4f50-4881-1086-08df56b42e5b
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:53:18.2367 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U2L6ygkLNwIMzf4nA1xJMRpp7d1FtH+BmiItP6e0TxUdPYxkxJmVArNFZ0lE9lAKCZmqTm2pDGmKpgJvpP2UcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11249
Subject: [Buildroot] [PATCH 3/4] package/freescale-imx/imx-sm: install
 m33_rom.bin when it is built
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some SM builds also use the M33 ROM. Copy m33_rom.bin to the
images directory when it exists.

Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 package/freescale-imx/imx-sm/imx-sm.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/freescale-imx/imx-sm/imx-sm.mk b/package/freescale-imx/imx-sm/imx-sm.mk
index ddb0fc0d25..aef0719f83 100644
--- a/package/freescale-imx/imx-sm/imx-sm.mk
+++ b/package/freescale-imx/imx-sm/imx-sm.mk
@@ -46,6 +46,10 @@ endef
 define IMX_SM_INSTALL_IMAGES_CMDS
 	cp $(@D)/build/$(BR2_PACKAGE_IMX_SM_CFG)/$(IMX_SM_OUTPUT_BIN) \
 		$(BINARIES_DIR)/$(IMX_SM_OUTPUT_BIN)
+	if [ -f $(@D)/build/$(BR2_PACKAGE_IMX_SM_CFG)/m33_rom.bin ]; then \
+		cp $(@D)/build/$(BR2_PACKAGE_IMX_SM_CFG)/m33_rom.bin \
+			$(BINARIES_DIR)/m33_rom.bin; \
+	fi
 endef
 
 $(eval $(generic-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
