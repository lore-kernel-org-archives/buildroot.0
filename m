Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF9606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hmF3YraQ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Z3kxqnq3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84BE7405C8;
	Mon, 28 Dec 2026 10:01:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zo_pTqU_b0wD; Mon, 28 Dec 2026 10:01:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4F26D40525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798452077;
	b=lAXYyfkCNyzAm/v+495e8OTL051a6yA5RPxPy0O66SE5S255obrMnbjh7xK3MnM9pUNa
	 bWbhQimoTOqK0aRO8QYwW2jjzChYSCmy4GKVNu3ok2q29zj/rqs4jth5A06N+pguMbjlu
	 3Je2uDKXIorzB7oMMw9hTp7d8FMj3Wu5SxAuT2b3Ll8q+ySdwfmI31qkfEtq6Q3W230vQ
	 SCJU3JeX56ipqMLU/4hfOFIBSA+ZDIEoTAjYXI2WqsaWNu9DlL6wLcM4hh1/RGIvcSs3y
	 NvNVEKd2+lmOzhy+pZKEmWorAEuHuhut6VSf7XpTd7+Hnkzi/DKHEqb9NqcJENTMkPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798452077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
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
	bh=9XKjt1TF6VLqK4joHKdF8hBs8P4aES1lGgJ80iVGCPE=;
	b=aRPMXGFpVNgD9pzJ5mWc5LK1BDowJzXuF5ymgrV4PIwJ2+cHSaapUmZj7EVxeQLTNNkC
	 OXYmwU8IPpopA+2bX1nUDM8CmAeDYR1VuGeoIGkgsgYd/eFpZSXtf8x51jsFayH30qzvd
	 Zt4V7H0xpoFrH9CMQ4FSbJhujprq41+/xHndd85rjpfcFadNzWSCAHHzxIBObsUTNEER9
	 tvOYkpEpdp3uwCGJ97yb3kP70VxswpyltfFtDSq4wfsgFo33O5hrbUXUeg+VEnCUtnxdr
	 a4WLV6Ptt0zteeSK2dI4QomsSfrorOW8Q4+8EreIs+glc7/7eRuCHcDrdXZXoaGKOEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798452077;
	bh=9XKjt1TF6VLqK4joHKdF8hBs8P4aES1lGgJ80iVGCPE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hmF3YraQm05VDJ5yqBByU19tiyZ/kgzGK65Y0D1Ichg5xJ9NfkzWDe6LoiKOcWv1V
	 6+wiqtIhDX2rC30qPvF8JNkb2+Cl548RG5yAnXfPZje3Xde+OSR5dROsHwzMcj86MG
	 wPFMUnxcLxO0CFi25Qs9YNyrVyw+e6ik00oEfmsIAYoFE9A3xkCWyV+UlvMEYvgeZr
	 GfV0XLPMvzZIYE1LAAlfbIxi4sigMdoVIGSJstakk35ksiIUY6kGjTIpUaIHRn+aJu
	 l2PBfYaQUtiSJc45IxrUHhECe0EnANHBEIHbOV288xkd/Pg9B4yNWSZVuOSi8abKHn
	 cEjCcwHVZf2FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F26D40525;
	Mon, 28 Dec 2026 10:01:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 771A11A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CDEF80B96
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NknbTGPCehEt for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:01:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6262480B98
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::1;
 helo=sy2pr01cu004.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=Z3kxqnq3
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6262480B98
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rkQki0uLPAOkKJHJXAFN+W4o3RfA7JZAfKSUc8DhZ7I=;
 b=Z3kxqnq3KQo6qxOe/9h2gvi0QS0546z1z5n2RMmTR6Emu2kj4DOjbYeQ6Efl+ZdTSKNBlJ0tbZM/A6CQeOUOfg52GduPgbIwNnqzRs4lyuu2uvqpGKCUjXc3JS6MDEkdxNCVwIvogrYA/okoyGX7sTDXRNM2nxD75K1LiQQNrMuk2tjxaYPMSOjjvUXdPzoDEBJgZI166wQytkIWYLieJ8G/0J2hb6MUGom3r4/1hqiZdga4ZWsld2kIj1utatzwo2hwstZ7ed1fvQVL6UhNcepVtO9+vmlKZyI4jZ497/fgKotMh/V5BWTU4PZVZtaT/2Ybj3dimF0bNp+MBpIQDA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY9P300MB1627.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:2e1::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 10:01:08 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:01:08 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 18:00:30 +0800
Message-ID: <SY8P300MB0041331C73E152BBCC8C73D9B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SY8P300MB0041A70A5BB1061455A75500B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB0041A70A5BB1061455A75500B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gstreamer-packages-v1-2-8d1f81935521@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY9P300MB1627:EE_
X-MS-Office365-Filtering-Correlation-Id: ec1965e7-fbc3-48e7-2a04-08df64c97e63
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|24121999003|15080799012|5072599009|22091999003|6090799003|261223233016899003|51005399006|41001999006|24021099003|260925184616899003|19110799012|25010399006|8060799015|26121999007|440099028|3412199025|26104999009|10035399007|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ZFVFTnI0YlJIbFM2aHZOV0FWVkJQY0FEU2J2bDZGUEFjc2ZyQm1kbFNTWklY?=
 =?utf-8?B?SHJUSzNMZWphTVBHNUoxZWdOSkt6NHFDYm5waFNnZmdWVVdQTHVEa1NESVlZ?=
 =?utf-8?B?YjluN2FHREswQjQ4MkZvVUZXSnZFWlErM1IwVGtmdTk4UXJtR1FmT0d3TFQx?=
 =?utf-8?B?dGtucWVtaStrWWQvUVVBWUpBN1ZRVVJ1aDUvK0M3RjU1WDZHR25WMmdCTWlM?=
 =?utf-8?B?eUYvMDRvdlVBb0tUeXlvWlVwbFh6MC9hOHpOL3N6YUZ4OWVWbjdQZnlvb1FJ?=
 =?utf-8?B?L1h1YTVYb0ljUXU1TUxWVzIzaEg3WDRXdElkcGZ5a0lJS2Y3K2htM1U2bkRB?=
 =?utf-8?B?UVJCK2k5Y2h1SitDZ2tYNFNaTVBQSGdaaG8zcEFiRGtJOC83dkwvOC93OGt6?=
 =?utf-8?B?bGlLL0ZqVkdHaDVQYlJvUzVBRldtSWRWcnBkSk1yVi9LUGRidTZwVXhGSmhD?=
 =?utf-8?B?c3l6TW5ZeEkvREFJeTZFL2VBdXorOEFLME9hUXoxVmtoOXpDMkptRW1wMDMr?=
 =?utf-8?B?SnV4ZytLRVZKenYyVnJsSDg0RDJxWDdTVXQ3YVkrZHVxdDhjRmhrTm5KVS9W?=
 =?utf-8?B?WkRDU2s5czFQZGpSN0wxZVVrSS9tRmt4NS9lVkRwa0FPRURGZXFhNDQ0T25l?=
 =?utf-8?B?aDRrOXd2S3pIRHh4T0E1R2QxWUM0dHRMU3JidW1YUFkrd0xvZW9sVXlPL1RN?=
 =?utf-8?B?aVpZVktzNjUwQlhQQ0pOWUFEYUcwZnVnTTBvR2craVZCenNCSkEyZEVUb0R3?=
 =?utf-8?B?U3hvbE1tRzkwd0tkZmxOT29WeFgrOEgreUwwWFhFQWh2YXF3NkI5R0h0dHlk?=
 =?utf-8?B?Zm40RDZqaVE5UnFHT2VSOE0yYVdyRFRwYTd2YmFIK1lTdW1wazRseWFJTVQ1?=
 =?utf-8?B?MmFjVHQ2SUtYNStEeEZLTUlQU3pTdW9BbzFCa3hLeVFDK3RtaEE2YnAxRGRs?=
 =?utf-8?B?VGFmbzJjUGJQbzkzdXZoNHdFVWVnd3dIQ2dlTzlGQ0VpeXQzRjNBWHo5QkMx?=
 =?utf-8?B?RExXeWxrSFR3L1Rhc2loRjF5S2ozeXU5SFFyU0hsd1gzUmtWMkZJd28rczdj?=
 =?utf-8?B?dVlSc1lhdkNCalBuRXF4Nmk3WU9WcGhCempldUVRaXk4MTIvUVhoVlhrdEJw?=
 =?utf-8?B?Qyt3Q1oyNDdCRElpTldhUlg5NE9JQk1XbEJYSjNTSGxERG9iRFlRM1dYeGE3?=
 =?utf-8?B?S3VGM016UklBVm5zOXlGVkplRHljOElhTUVkdUlxejJxMTBGUUdzZXNWazlq?=
 =?utf-8?B?cU9sanhXQ1FlWXloMjl0clB2b3c2Ky8wTEpmTXJvdWoxWXVBbEhJM09vMnlO?=
 =?utf-8?B?WE53S1VlRmtxcElRTHRkeVNZQnBKUnJjZCswUDl6ZW1BY0NUUzNDbSthK3hu?=
 =?utf-8?B?bHB4a3ZWVXpDUjd5Qlo4YStUSVVQTlJxUHdOQlpFeW9ZTDVWaWhvYTloL1Jq?=
 =?utf-8?B?N0RzQVl5UXgxVWVGQ2NxL1BnVW5vVHhHWVBGQjJiSyt0NXZqZHcrODN2NEFF?=
 =?utf-8?Q?zWdHTs=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?am9zeTlySEhtc0FLRU9wSTduZ2IybFVWdlhwQm1zNWswL0crL1dNN2NTS1Nk?=
 =?utf-8?B?Y2hMT3Q0ZStvMVVmMWdOemVOZ1NBd2lCWU5IeXlSdC93OXM5L3VqeXhyS0c4?=
 =?utf-8?B?cTE3NGpjenVYWksrbEFNTXZPMnNpUW9QeFZGYW55bzNtb0lsR0R1bi80dXpW?=
 =?utf-8?B?ck50YXJOb1FRRXVKWEQxSDBGTWJiRGN3RzNNZHA4RXAxaXd1R0FYQnJsSmxw?=
 =?utf-8?B?cnh6NjJhTEFuN1lSeVg5S2hXdms3OHc5UVdQTlo2dFhsbVlXWXVRekF2eFZG?=
 =?utf-8?B?Uk5CT3lIYzlCT2NlV3BaZ1RMY0R4aHVodjdnbVFIUjYwVDdrZXJlMzhxamRX?=
 =?utf-8?B?cnNFWHpIKzZ0a1N6MGd1N084Q0NWRk1NR0MzVWNpWlVHM3FpQVdVN29yZ24r?=
 =?utf-8?B?U2F5OWFybWcrZnpsZDJjNUdmbnA1QjhMMGxWNjJsc2hRQnc1Rk51WjdhTFJl?=
 =?utf-8?B?TTNNa1FLMXppWkVCMmFDcHRyVWhnVWFwN2UydHVJQ0ZzUy9JdUxtQnFPYlRy?=
 =?utf-8?B?U2RxTGhWY0U3cE44VjEycWtYQlpYVU5VbEhKOTdDU2Z1T3FqNFpHMnNRdTNx?=
 =?utf-8?B?dUlrOVV0VzM0L0Q1elBiRDhreVBCWEtwUVQ3UU9KeGcyVEpLMnpJejFJUS9G?=
 =?utf-8?B?eFpHOUFrdzE2dS9xUlZkeEZwQkRxbndwcXNmK0lSRDBxSzc0bUh1WUlsMThO?=
 =?utf-8?B?elVJRXJnVHVLWTFmMEM1YlRzZkRCMXBCY1lXMzNuUWtXeEJPUy9hSWpQamxi?=
 =?utf-8?B?bFZuQStTL0NWR2w1a2RkLzN6dXkzUnpWT3VMdFJUS1cvUHRhSXVNWlJpdm9E?=
 =?utf-8?B?aHZUdWlkRlBTVkQzOFViWWhSekFXUElOcndyTUdoZ2JLUno2Yi9Kc1JEQzNW?=
 =?utf-8?B?TSs2UXdTVER5b01nRjNITHFoL2wvRkMvTHNCdndQRG1mRGNvVXg2dWo1ME5j?=
 =?utf-8?B?TU1QdjArNklGeGlFYkpmMTZ5bm5uVnZ6aW5EbTVhOTdZcm1CV2kweVZWa1BZ?=
 =?utf-8?B?b2dFRlRUVzVxRW9DdzhRLy9tekNEdTh1YlI5d2JKUlUrRnRXRWNDL0ZuSXVt?=
 =?utf-8?B?ZUVQMU8raEFqeldWTEVLbWJhcURrNWNBL2FmMGJlbzJycnBJWHZSeWUwUGFa?=
 =?utf-8?B?NzRkdmp5OFhpTEtISHVFUDRaRDk5V1hyWFQ5MHEralN3LzlQZXZBdmJZdXZY?=
 =?utf-8?B?dWt0b0pGNGFvbzVPN2pwVnJQOFlQcGFBcjFtWmNQWk1FQ2xLUmFlZmZlM20y?=
 =?utf-8?B?ZWRvVTBXT3lpU0JkRjFibVFSZks5QlcxZ2pvdUNtZW55SHpRNUJ5dTdkNjkx?=
 =?utf-8?B?b2c1VHNnTERTSUMyUWlMZ3c4QkhERGRDbkNFWEswWFNYOTNVQmM5VmJTYXVB?=
 =?utf-8?B?dkw3djllT1g0b1hnRTZ2MmFySmY2eStqbDJkditwOFdydnBteVVvWG8zemYx?=
 =?utf-8?B?WmlPdFozakl6c2t6Y1pwZXVYbHhwdHZjQzNHRWY1anhDcHplN0crYVRrQWJV?=
 =?utf-8?B?MlZyV3RIbHNEMCt3aHdwN2w5UmVESGxOSVhzTEZTYUk0TTFqL0xxeThwaXZ5?=
 =?utf-8?B?K3JxZW0zd1NQUVVkZmwzUHhtT0lqMjNRZGMzNm9xWXQzbFpZZ2c1MUhQdlln?=
 =?utf-8?B?ME81ODJUNlo4cXV0RUF1bUZPL1RDVWRGQ2tqSGZEU09oRDN1bEFFdlFiVElk?=
 =?utf-8?B?VjZwdHRyTFZHOW5PMUliM0VkQVJsbUZCWnlrR3AwZjZCS25EZENFSDVGb2ty?=
 =?utf-8?B?bUpOM2ZXUHpjdDVBaEtEcllCWkFNSDMrK3FmbDNCeWZab3JKa3ZUTVZRZVRK?=
 =?utf-8?Q?Rb0Y6VNyxoDB2LB1ncy3zOrX4I69eFA7cnkb0=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1965e7-fbc3-48e7-2a04-08df64c97e63
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:01:08.3100 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY9P300MB1627
Subject: [Buildroot] [PATCH 2/2] package/gstreamer1/gst1-interpipe: bump to
 version 1.1.10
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://github.com/RidgeRun/gst-interpipe/releases/tag/v1.1.9
https://github.com/RidgeRun/gst-interpipe/releases/tag/v1.1.10

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-interpipe/gst1-interpipe.hash | 2 +-
 package/gstreamer1/gst1-interpipe/gst1-interpipe.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash b/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
index 6e9f48afd5..6c699f731c 100644
--- a/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
+++ b/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
@@ -1,5 +1,5 @@
 # locally computed hash
-sha256  981c40d4da47d380221d0435393416b42bd762584c905597de5fe5c373ee46ef  gst1-interpipe-1.1.8.tar.gz
+sha256  26a408dd69c95cc8745bf65fd2f2df100988a3b8da99a030440b82f4ed85be5d  gst1-interpipe-1.1.10.tar.gz
 
 # Hashes for license files:
 sha256  16d7caa6cabbfd0ca47e064a7b48cb446d013e84ca88c854d6470851752136d5  COPYING
diff --git a/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk b/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
index 66af0e154d..867a571f5e 100644
--- a/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
+++ b/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_INTERPIPE_VERSION = 1.1.8
+GST1_INTERPIPE_VERSION = 1.1.10
 GST1_INTERPIPE_SITE = $(call github,RidgeRun,gst-interpipe,v$(GST1_INTERPIPE_VERSION))
 
 GST1_INTERPIPE_LICENSE = LGPL-2.1

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
