Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9149606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gt0FiOTU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pQUwSYTZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A2F7404EC;
	Mon, 28 Dec 2026 10:20:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t4bXaa0M-puR; Mon, 28 Dec 2026 10:20:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A9609404EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453204;
	b=J5nXy92f+Dnw+JKknm2Ms2A51fYYxkUa1rBMFPP+n3cAN/52WOf7q6rIgECy/OYwsNUQ
	 GfjJkparfG65vI+NvPuSU5mGuFdH3JiH8Yk024+yXEJcSmpuePgXpY/5Z9f+liwqJl8Gk
	 pUHzxCDpPDY9qL1pjXPuC2IG5MYohw1LYmmWBqgQKqT+JbFQEn6+2r7+AgItc6m5XEGtc
	 Z5aQSX9Ja5WegN/uCA2p8VnsD+F4E0u1dDXnqCndvCGxyqCP19+Lmnle3SoXq5RXO9llu
	 bMOpvK0A5DBZhE3+FTThXmfVi1DwxHjaOu/FF9St5Qlte/wXpSgBiV64PqVf9OzFjkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aoePgyjMH7D8/U/MXh+9ALtvk3k+rGet/l+Zn2yMiIs=;
	b=FqIS8ffgkMksjAYpuSCl0O7tfQ2r1G66ubN0Pki6+RSKPtTyqvfHMC9jfB8dElS3E09d
	 I3kIpISPOl/L80P3KMTs9Hf7/+IHe4ROFdBOCMtVAtO6rqnuvQmtYQMKTOE+D7u4ajH1V
	 +fKUFs5YbcZ+/B2ZPiKV97wjLWCFgL6tCGt3uvJlbCy8HDJKnL1a8fgnUpHjjXjDZbGpR
	 1UCnCG9/LYNmzZ8LDke7dmuTUVtTcFyOcyDnOuTIaTyK+l2FvPOghPb9yw9uGxJCyKuYV
	 q2B3DcWLnh+L9dVfdu+fz8itvhfj1V8elfuFUJXfn5Ljjj3DeEs4cgpYjG51JGY1lig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798453204;
	bh=aoePgyjMH7D8/U/MXh+9ALtvk3k+rGet/l+Zn2yMiIs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gt0FiOTUm8gE3N1/UbuEoUDsfq7sZipBIBP5HdBxSEPAId4fSXf5IHOI2H7rgywHe
	 kn0KtKSwgY/J+YbaKoS1FkdgviSeJprVJNhPq7cCihhXoXmkjHhZ/fEdZsA37ll+oY
	 hXQOc53jhmybwA4BR3bcfvU2/i2So8e2Em5i28N6QR6YOvyQAhJP+7FzjqEiauPmOo
	 /x4iSLvKDFyxa+0jxnOBdciYvk1qxowxOfc5gMxDBEl0wfFhB+8DEL/FUjJg+qbpAi
	 kZXRS9YVOqLKRZhr2nKv58vNBVwZ0rvP+HikpRJBFx3ai4IR7LPxubU6OQkgKBveTP
	 VgKYPyzhhvyHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9609404EE;
	Mon, 28 Dec 2026 10:20:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BBE7FD1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:20:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AD89D40093
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:20:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TKm1BpCGIqWY for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A3AA44008D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=pQUwSYTZ
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A3AA44008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8cBv/R4FlYU8690yYyA5TMLKh1MnIfA3AXl/ZaSx4l0=;
 b=pQUwSYTZ0Wfm2Feo+hhVl/33zukX+LxbIXYkJfPe4LEFR9x/G575XJCI+oC9m54mNlnjq3KGQy83PqANJhx52FxG2c+/TLnkFzIVSmWxBUVKCFckHcRVthDmtV7110msteEp4csQ89mGN4w7TcnRXBWGiKikTUWek7wJZaoo77Tgfl+k0BzmMVJjN5iTTSHWElfytrGjL13WQB6NuiF83FPqO9maLn0ftUmmsRopa51kSO8t+9+EZCmh/Cisqv3oR4yHvM1Apy51s7+ClLb86hwLnLmxqpLHa0z2/umfPBCEFDoflkIZQtGZ4jQB6NGK9hmh/qBNhrY1COa7p+Cx2Q==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY7P300MB0670.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:28e::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 10:19:53 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:19:53 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Fengwei Tan <tfx2001@outlook.com>, buildroot@buildroot.org, 
 Chris Packham <judge.packham@gmail.com>, 
 Eric Le Bihan <eric.le.bihan.dev@free.fr>
In-Reply-To: <azIv0C0VfGgFf3pm@windsurf>
References: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
 <azIv0C0VfGgFf3pm@windsurf>
Date: Mon, 28 Dec 2026 18:19:42 +0800
Message-ID: <SY8P300MB004176200A1DDB5CA0A31FAEB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TP0P295CA0013.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::18) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179845318230.764332.17315523160891566484.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY7P300MB0670:EE_
X-MS-Office365-Filtering-Correlation-Id: e632ce6a-dd8c-4dbb-b4e0-08df64cc1cb0
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|24021099003|51005399006|19110799012|8060799015|260925184616899003|25010399006|24121999003|23021999003|15080799012|22091999003|6090799003|5072599009|261223233016899003|40105399003|1602099012|26121999007|3412199025|4302099013|26104999009|440099028|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Y09ZZmgxS1FnM0YyNDBVQ0RUSEJJbjZkbHcra3M3Zm1VYXZyUWxPd3VYdDNW?=
 =?utf-8?B?cnlnbjJ3ajBtYzI0M0pKdSt3N3d1MXF3ekpNdVVGT21MQXl2a2VxdVliOUQ3?=
 =?utf-8?B?MjF1dUZLOWQxeFhDTXprSnJoeERNeVJUT1VwRDJDK3JLT00vbnB2eUpETmdM?=
 =?utf-8?B?c0dKdkVISENwZ0dxNmZlZ0JkRHljT010SmZvYUw5WUFtUHU4cXo0M0xSU2JN?=
 =?utf-8?B?WEFvSnhzdUw2c2xVWm4yRnNaR3pIblI0ZkUybmk2Mkx0WlBlUXBEYUwwRWwy?=
 =?utf-8?B?dmpaaFNSNU1JQjAvVEJ0enZQSVdTVlNoa2ZFSGZ4K2ZSdWhYK3FqaWY3dnc5?=
 =?utf-8?B?WUgycy85eWZaTUNpaXFGVlZ5bnBvb1hjaVVXcjV4dmRxMUZXSUVhbTMzdjVX?=
 =?utf-8?B?RzRzcXlONmdwMEQrUlJXMVFidDdQUFBNdXorMkpPdzJNSWIrSzRFaDBiUWp2?=
 =?utf-8?B?ckhqVDJML2lPaC84N0Nza0pjcHBCVE5MSnBYNDFrVzFUNThpa2RPb0l6NWNp?=
 =?utf-8?B?KzI4YXFkSTFpazkxYnVPOFp6RGJQcEE3Nll6czNFOVJBSDRYR0ZreXhoUzlU?=
 =?utf-8?B?RWN6TnVhWFlnWU1IK0c3MFR6dG5NSFJuZGFadWlQdENacGF1KzVZRHZieFMw?=
 =?utf-8?B?bnJDeWlJSmxBbU1vUWJHOFI3Z0FLanJZRDdnbTJUM0l2ZzJTN3JYR0NWZFlN?=
 =?utf-8?B?SFR3NjcwcDdqNDRnVnUzQlJUVWtSOENvbzZDZEhhdEljZDYwVVljM3lTb1Ra?=
 =?utf-8?B?T2RLcXdlM3RrM1F2RU16RDByaENjZXB4bjFMb0pkT2xVaEw2ajc0RjQwNld1?=
 =?utf-8?B?MVU2L2hMS2dJaTc4Wmhadk92dEdnRVg3TkJvRU5Od2xKbXhlNzZSd012bExJ?=
 =?utf-8?B?VGJ2VUljOVNhYU1vb3dJekFGdTljREc0MlBlL2dyVFplVlJmOHZ4bmJtMWVN?=
 =?utf-8?B?SHNBSFZXNHZkeUhmMnUyUW5aVlR2U3dLdWJSL2NRcDdudTBvYUVMRUlQQkFk?=
 =?utf-8?B?Z2RhY3FMTUlTMWlkUzJ2cklkRnNLMHd6amVPRDF5QXFkcStOcm5XUDNuTHU0?=
 =?utf-8?B?K2gwSURuTlRIVHJzU29YYXBjUjJ6azYxWWhpMkdOcHBLZHhaVkd0S1ZPWmtx?=
 =?utf-8?B?UWRwY05HNURpUEkvK3BPSVdQSWRVRWc4MFhFbk9TWWMzUEI4SkpESG5qK01Q?=
 =?utf-8?B?ZFdPbXRiY3hMbGhhaDl6aVdNYk5sVWZPZnpkd3hibWNhOGxPUVBvRHpZMElL?=
 =?utf-8?B?bHhXaTFWaUdCV0hNMTlzYzc4RDdoNWVuejJObE9PK0ZxN0RoWWtOYUMrRlhO?=
 =?utf-8?B?cUpuYkpkeFBmY2IyQ25ZTGJNblA3a2poMXhtOGM1cEZCWWo3dEhmcHhNWStR?=
 =?utf-8?B?TW5pMHdGU2VSYlF3YmlOcERBemhSeExGUHdNSXNNMnpKNTJxM2tIZnVXUUFZ?=
 =?utf-8?B?Um5hZzZsaFA3YXBRNWxlOHN3aTdjaWdaNGxPajltUUpPZWl5NnBFb1hMbnNG?=
 =?utf-8?Q?L+2bWU85IIHjYQwu6EoBevGh8yV?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2FwaGVMRWRSM2NaVVNKMGE0Z0xVbVZTOUFjNEZVYkhwODZNTWw1bHU5UFZp?=
 =?utf-8?B?L284bXVXcThyN3cyM0pKeW11SE1zMVVBRHhrdko3a2E3YnJ6NDQ5bWVRQmUx?=
 =?utf-8?B?RTY2REJsYW9RcS9pcldrOWI5YzFjZnV6b0FVckM1TEFkNXpOTDJNblBYVkhr?=
 =?utf-8?B?ZU1iOTdYNjFLSWp0ZkZGeXlDRWMyVDNsR1VZK3FZdUhKcys4SWFLbkJydUNa?=
 =?utf-8?B?NnNlT1ZYVVVYL1JGZ1ArWUpwd0hRdU1OeDNVN3doYzhHanRrWE5jZ3dtRk9E?=
 =?utf-8?B?YmNXbGtEckFsOHVPcGhyRGpDenZ2KzVsOFlpTy9WMkJrSjB2TGxhand4bFVh?=
 =?utf-8?B?OGE3SndMaGIyMmRVMVNRdk5teFBLWkpQVkxYMnRNOXNEMlB2VUxJRjI4eUov?=
 =?utf-8?B?L3Rjb1VyTnZEWDNWU3l5YTRnYzFaVWFmUlpXT0k4dUpzOUcvaGxnTXZya0Y1?=
 =?utf-8?B?azZPVU04cTl5N3hCZEJCdWc0S01ZSzFzUDRUNkRPV3pPTWNnTFFFQW5BZTFK?=
 =?utf-8?B?YXNPelZiRWhsUlhNRUlCV2pzcEI3aUxvOUczT2lxNnJCL1BKazQ2blU0Y0Fm?=
 =?utf-8?B?VG8wak9yR3IvSDl2Vms3ZEZITXlld1JvR1lRU1Y3aHNFNldaOHhiMVVTVGEr?=
 =?utf-8?B?YzJyenZxSVVQNjRmcUo3Wjl2Qm44NWJGbEJTOU52TjBLUEpCZS80SldKTmhn?=
 =?utf-8?B?SXZZbXMzZG9sZ3RqekN4UWZKQk1IL1NaU2NsQmd4cUc3K1NEUmhHYllkaEtl?=
 =?utf-8?B?Z1dDdE8rakxsL0Y3dGZSS2pTWWVRMmRCSEI4Y2wybGdMeVVRWitiRVBEbU51?=
 =?utf-8?B?WnY4d3dETGozU1dtNTlNZDVBaU5rRzFGbVE5a2lPUnRHTURtZThzYUN3QnE5?=
 =?utf-8?B?amdhRUVZVW8rVUNZcWlOOWRudVJsekt2OHUxQVZVajFURTdsdDlVNU1XTFhY?=
 =?utf-8?B?QUZjamNBb1pTVURxcHY5QXlBMEdla3U4Z1F4Uys0Y2h3RDlZcmg2N3o3VGhq?=
 =?utf-8?B?dnBrRUo3cldVSHVyT2tGSUR5NjhuUnFpc0pWQUZaTENsQWJqalhhUUlBRVBN?=
 =?utf-8?B?QkU4T2tBUmVOQ1hzRU1RMENJY0F6aCtCTkQvZnVSZHhQUk1xcm5wNVMvUDVW?=
 =?utf-8?B?ZHRlQy9RRGhPN1VlZ2dlL2tKWjgwdi9ycjNlUFV1TlR1VGQ5V1Ard1JyL3VT?=
 =?utf-8?B?REN2Z2s1SWxQT3FjZkhEVE84NTVsSGVyNVdrWlJtNjFsWjZEb212d09DRnZS?=
 =?utf-8?B?SW1YSTZRY3hyUGJuV3ZJRTRBODRLOVdJUWdUQ3RubnNROVZEaWdwZUZIQzNz?=
 =?utf-8?B?cy9wLzFuc0dwRTVYWHoyVlkwVVNTNzJYS1hRdlhXWUlsaHJQLy9UZDVEbTZF?=
 =?utf-8?B?cXQyWVpoNzVpdCtDK1BTUEJkRzdla1lOekdXNjdkQitMdUZ2US92SDFhNytv?=
 =?utf-8?B?SE1oL3I2bmVEV2xoZ0M3RHNXdWk0eDA0QVpJVzVFRytXRTczUE1uck8yNmFR?=
 =?utf-8?B?UFhFSzd2bDlCL2lRYnIwTFhadFN6VjBWQytIRkZzQ1NiSDhYMHh3dzU2RnRD?=
 =?utf-8?B?QzJkRlFIb0JrdTloUlAzYjJxY3g4d2VHL3h0b2xYWnFObEJSTjg0clorQjBi?=
 =?utf-8?B?c2x4OW8yK01vUTRzWW81ZllmYXdsYWxLZ2UxcmRPaXZWR25mc0cwODFIZUhq?=
 =?utf-8?B?b2R5cnAwL2FEaWtYY2RUdnR3eXFCeU80cGNIZHlOSHZYM0tPQllHS1J0OXEv?=
 =?utf-8?B?czJDSW9DWi95cGp1TGlkcnpoOUJPU0JIUkNsS2lrRUNPVDIyTmFyWWFCQUJ5?=
 =?utf-8?Q?82YDD8i8DZZjUT+UGbeBjefPpdf4sSM9a8OvU=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e632ce6a-dd8c-4dbb-b4e0-08df64cc1cb0
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:19:52.9348 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P300MB0670
Subject: Re: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-shark: switch
 to meson-package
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On 2026-12-28 10:46 +0100, Thomas Petazzoni via buildroot wrote:
> I know I'm going to be a bit pedantic, but could this be split into 3
> patches?
>
> 1. Switch to meson
> 2. Thanks to the switch to meson, submodules no longer needed -> switch to Github download
> 3. Drop libxml2 dependency

Yes, though it can only be split into 2 patches because switching to
meson introduces the libxml2 dependency, which is marked as required in
meson.build [1]. So we have to keep them in the same patch to avoid
breaking the build. It would look like this:

1. Switch to meson and drop libxml2 dependency
2. Switch to GitHub download

I will follow up with a v2.

[1] https://github.com/RidgeRun/gst-shark/blob/3e3370e3cc66912f88235c43a3b926ea8fc35313/meson.build#L46

Thanks,
Fengwei Tan

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
