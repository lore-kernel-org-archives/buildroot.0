Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9185B606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 12:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WQpDH6jx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H6g8RjUn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8722B405BB;
	Mon, 28 Dec 2026 12:46:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RWGhRqDIaPxl; Mon, 28 Dec 2026 12:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A58D94056E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798461993;
	b=qmZ8NSHcay+xpqrC4wnH/G7+QmFfPtWAe+o3WvP6q9ryVUpDoNcKjvxMALn93YltjjYV
	 FSDEOctNTEo3GlF6uy290pHI7OSEps9p1tXWyw+HMtWRTwnBfPn1Z1Q4BJtx4MzsywNuZ
	 2mljHwGwnU6dLd9G94JUB04wBMYrFFfYFL/AhulF6peqYhta6r8A3rQuXRraGxTj3ZIBU
	 HDKDSpwL+wbwP1q20dq7dkZfsuEpnmoytSwaH5ZlpQ7vZpmwt8BaqZMjFpokotuxsOS50
	 w3FhfARnb/9sTl0pYHGvOiuAjaRxnXYMOwi1QqfLB5oJ1R264WI289zzLeg2gs4yryQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798461993;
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
	bh=99y3wWvhQrEsQ5y0EqsZ2aQZSVXQPSnXg++gcDWo8yo=;
	b=S/BZZZ/N4B3dTgNPITFz+h45iAT3asfL1NteIIGzFPj7DxR8SBFY6rXT1ne/SAKwvmDc
	 05uC02M2DzF7gNtyjQXH7GPU+crJPO8cBBvAbGhRI0CI6zypuzq1dV8j05TVcrf6Hmoix
	 bsNsLW+WhTajlxpme4CaZpUiW+YXNVzQrVnWTlusjd9hkqr+oeIF+XVvOimfJ3O18GxqG
	 h0cZwRGXxPGoq/8H8hGrZmP9KRCtMhw7jsJ+9KAkYHqH5QJ3tPLB75wqAUCQPFAjNJE5d
	 W/iiJFrQ+X9CW3qN47iE7dOMlQLXfPAQ39acPCcTsjrrypIUGnibggDsHd1ehZ4tCHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H6g8RjUn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798461993;
	bh=99y3wWvhQrEsQ5y0EqsZ2aQZSVXQPSnXg++gcDWo8yo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WQpDH6jxLAdcQoKdgCmHPn0BmapHE+N8h37prFmJB0dwwfQAlVJRLFOELxmlAKx3A
	 SwJ4FRk9A6kBkTDDIqP3Mq4gLiQKmJ1SsDH2EKGsWYUw76iqrjsS8Lpar4W1tfboiZ
	 0S+c982qSx202KjcKasQLUb0kg5S487ysTMOexsEQQjh1XXbvo1n/cj9TF8Bio7N53
	 gZ1YoBDflKl2c9m4us2wlCzJAnEsKp3uYpTrDOVDLbZIv2zgZLBO/Gn4pDhqdGvctZ
	 JmgrvWfGZGpJSszh1Ny2g6M5ZVcaJjLTeGvaFyJ5QNXiWZ6q4pm6+HJQYgy1yYvhzr
	 lRon0ckQCOe/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A58D94056E;
	Mon, 28 Dec 2026 12:46:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 739673D9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5930140573
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gx2nj15YfPdP for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 12:46:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 23CB54056E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40d::;
 helo=sy8pr01cu002.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=H6g8RjUn
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 23CB54056E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A2s5T+K0oNowKA77pM/7VLFG0iEcNKfwllqjWxEkuT0=;
 b=H6g8RjUnD8MGVMxEyXOgjYi1Vg/V0WKX4YO5mscdnKrBstcjM9ppiuyBx6njVitQDWe0cZPz8ACYZKbTCIbHPgcDEw4+RhM8dG2wfow7KKhh4PdkL2ohvngIbgo95e2ngUvVNikSUSqTkVDo6mDPdKfwIVb9hldf6OmGaazEvdnoPuqIttN3/Xijy8r4PJ5I0jHzh3Y6oMsGzNltIdtZZh/wNJQmxb44hJz4kcTmNPYq3hbKYQMUi8BuA5KGDXsrQQfwOgpCOfzItjU7eA9GnK0tqwX3kFDzwKl2ftT55VG3idPIagP43k3kfb+6YlYcfhCOhLokAbWoN2PkDDVaog==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 ME0P300MB0767.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22e::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 12:46:22 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:46:22 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 20:45:52 +0800
Message-ID: <SY8P300MB0041903F91ECE4BD657CCFB7B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0040.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::13) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gst-shark-v2-2-6b956b2b3371@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|ME0P300MB0767:EE_
X-MS-Office365-Filtering-Correlation-Id: c44d10c8-256b-4408-b53d-08df64e09363
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|23021999003|5072599009|22091999003|6090799003|24121999003|41001999006|51005399006|261223233016899003|260925184616899003|24021099003|8060799015|25010399006|19110799012|26121999007|3412199025|4302099013|26104999009|440099028|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ejdvRFVScjd3SkpNR2hTdEFLWC80SVVVMG5mWFdobGNVa1BXZUM1Q3NIVVFa?=
 =?utf-8?B?cXBMNGpieTU0cmtCLzgrSlpBS1k3SC9Wc0pMd2xBQXdVbkR4b2h1bmNOZWFo?=
 =?utf-8?B?MmV2amxWc1ZmMHRUZlRRWTVlMFFWd29OcXluc21RV1h4SSt3YTVyT1UxSyts?=
 =?utf-8?B?TWtXcU43K1F5elBLb0VOOGdKYWphS3NteXFORCtLR1pmbjk3T3B6Z0NkdCtR?=
 =?utf-8?B?bHZRekV4OUVCaFZPRWhTYjN4VG1McWZnK2JDYlNhNXVEVWFSaDNNOStWZVVq?=
 =?utf-8?B?UHUwcTFxcXIyVUMxR3c2OHc4RFRGQ2JxRmRabDNrK3dxVlhyRlFrK0M2TEFN?=
 =?utf-8?B?UDBmUlFEV0tCdFEwREkrRU8wK1dCTTU2VWo1TDZDY29IeVVaL3kzUU13Qmdy?=
 =?utf-8?B?U3VpRTNqTzRDa0Fjb3Y4N1dlMncrMyt6NnpEc0dHT3IvZnkxTWFYampwVmtm?=
 =?utf-8?B?NUREZEhnT2RwaUZEeEFablp3Wnlxb3FFUTNGS29hVTVoYnRybm9ycTRjUzFJ?=
 =?utf-8?B?RXB2OGd1Z3YyN1AySUJEK1BHWXJFS3ZTWlFZYVZzcjlEdjJUMWdCWXpHcHVB?=
 =?utf-8?B?UCtkeldWY1RBaHJHMmhZTzlwSUVzcjB6b2lTcFBLY09aNGl2bytGVzdiaEhH?=
 =?utf-8?B?YWdtSVBQMXdab29mdXh6ZDFxQklWTGorOWxpaGtHeWkvamU4QUI3T01GNEdo?=
 =?utf-8?B?aUUxUVhhWWZLU08ycmRzTEN4Sit5blhnb2wvWFRoNW43d05WZGxLVmZzR3lI?=
 =?utf-8?B?QWZrSXpxOXFYVGdHVTVMY2doWHNwR0RzeFBqaWYxbEREQjIrL2E4NEduSUl5?=
 =?utf-8?B?aVJZMlBtdGRzQk1hMlJFUms1WklqYXRVMUVKYXNkWWh6L01NR2NYTTZUSTI5?=
 =?utf-8?B?ckNyTkFQT2gzNmpJd3lsOERUNEloQ3pTRVhrVWROU3hNb3RsU21jZFNSdFRm?=
 =?utf-8?B?bTFYb1NhQm94L2VDWFM2elVEdTd5TXhJV0QzSUNWUHJTc0NHSE1CUjB3bW5n?=
 =?utf-8?B?Q2pYSW9HR09zSDRyUm1YWDhZV2NSL1RrOWpkTUFiQmluSkpUVmpzWGpVdGZ2?=
 =?utf-8?B?OFRSVGNDaVlhY3Y2MHY4R1FkUy9YbzR3THNFb1VvYm8vTnNLVUFXNk5uYjRi?=
 =?utf-8?B?WUZxZHk4S0VnbkFranZzTjVEUjZRWm5objVmVUF0TmhzRVQvOUZSNWpHTXFD?=
 =?utf-8?B?ZXJheXFPZmZZd2NHZHVKSHNhSk5lNlZueFE3bjlFa2Q1cEFrclcwSVdCcWhn?=
 =?utf-8?B?M2pxNnhWZEFBVHBYejAyaS81WVJSWUVLNngrYXI3YXViT1ZQWnVDbU1qaEpC?=
 =?utf-8?B?MXZMczNpU09qc09mRjlOVmkzcHRjWkpOQjhJM0VBY0NGOWh1ZllodVFUVUxZ?=
 =?utf-8?B?bFgzbUZpcjlkWFZvUHBFdUdRQTFaTU5nOUdqMStEVUFnQUlMY2liZlVUdDhV?=
 =?utf-8?B?OFVxYTlPMGYrTldFdG1ySERLOUxoaXFPQmFlSmJVbDlvUkczWnFvZ3IrL3JS?=
 =?utf-8?B?Wmp5OElmM0Y2bHh6R3BrUEJ6cEpRNmNBN0R2clUvRUZGdHhITnlPQVhxU0g1?=
 =?utf-8?Q?shfItD8B5bBBTxWBwgKuub1HQ=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mk03M1pVYkgzQXZVcWJ3bllVbXlieWV6WVVydGFLKzZ4ckdPVkE3eVUyMGJ2?=
 =?utf-8?B?QlQrREhiU2Rvd0VzbWtkbE5tUEV4UXQzemV5WTB4cCtEVjRrdk4xSStyVTRy?=
 =?utf-8?B?Wnp5TGtZMWgyYjRtZW1KNzA2VWx0ZWtQVlNIeXQ0M0JRMS9DREQ0SVpnVGtm?=
 =?utf-8?B?RUovNmd1UVBtdEdhbStHSjdtRUhTMHVYQmlBbENMYVg3d1I5Q1NubkxORXRF?=
 =?utf-8?B?ZGNidnM5U0VET0ord09jNmU4UGpnV081dkNMa2JYUkdPOXY4R1lqRDlTOFFr?=
 =?utf-8?B?V2lkMmR0WEQ1cmVoTlJoRklkcjcrMFVYOUlJZWQ5SFV0aU5Pejh2cHQrYU4y?=
 =?utf-8?B?RVIvU3d1ZmV4RDlPd0l3aU15UXNYbERxOGUreFV0blAySlJoQmtPWHhGSHJL?=
 =?utf-8?B?VDNnV3FjTS9EMnVmdlMvWHZ1SHI2ZTBVWmNuV0dsMVYzNTYyeFBaSEdzYkhQ?=
 =?utf-8?B?SU0zMlYxOEVSTEdpV2FXK1h0VGhpOXhjWDlXY0N3SUV4aXRXdFNQVU44TUpO?=
 =?utf-8?B?aEdVK2JQcUdoQXdNNzlnaWNWaU9xM2QxOHpCdHYzU1J4N0tqMEFseC9MNTNw?=
 =?utf-8?B?MThmRUYzbXljVGx6VGl4YUFFMW8yWThobGNVTm8rTFY4UEo2K2ZWd1ByelNF?=
 =?utf-8?B?cGRFMUlOaXpzVGZWdmxFL0dwTXF1dUpTNG10TlhNeXA1bGlTNDFjV0JsY0Yx?=
 =?utf-8?B?QUl6SzM0YkF4UzVLUEwvYlJGSDNpS3RNVWlia0wxcUxnaStxYk5pT3VyQTMv?=
 =?utf-8?B?Y1JtOURKYWUydFlIUHdGQUs4YmFkRnNqdG5yKytsMEQ2SWMyVWROR2FTQWhY?=
 =?utf-8?B?NWlXMWhaRERUN3BKb3ByTVZaQ2d0Ty81WEsrdjBMTGZnZFBHRXZBc21LRk1r?=
 =?utf-8?B?Z2dSM1R2RHduRzNwNlhZZU4xZi9TcTRWdWpVUlVmMlBLZlAvMm1BMGlsREpJ?=
 =?utf-8?B?b2h6dGJvQm91NzlqYnFoL0dvUVBKKzdGUWFzdUdSaUI3TDk0MWplLzNieGpX?=
 =?utf-8?B?d2RLdjlnN3VUUnlTOUFyZmlLTlp1VFErTTFCTmNzSGU2Z3JLQzBWTnlueVBp?=
 =?utf-8?B?Y2MvT09neFB0NDlmK0J5TnBlSWRIbURPa3RWTXlhcFhDYjdtaElQdkwremhM?=
 =?utf-8?B?V0Y1RU1mMUNhMldFQlFmbURRVWc3VlhZNXJGR25MWDBLQWtEa2E4SlpZSVdB?=
 =?utf-8?B?OGRoZHVoOHhMd0h3VnNRcENvQ0o5MjFpbFJNbTJOa0JzWHlqMmhFbWFxakor?=
 =?utf-8?B?Qi9tZ3hlN3E4cmtnQjhQaHlzWGhSRGdpYlcyTkIxN0ZtWFdEN1orRnBDcFdu?=
 =?utf-8?B?NjIxSi96TmVRL21xOVQyM1VBMittREhvWGJ6SzkvcjJlM0kwVUNLSkZVNUNa?=
 =?utf-8?B?clZ4WEZ1RTBNZEF1QkVnd00vSXRXdlN2ZEpzNmxGbUp2Y1dNOXRFWWExZFRl?=
 =?utf-8?B?S0dLUDJ4VkxJZWI0eGNOZ29ab0RLazVZTWtpeXBJMGZOZkpLUmc0cTlFY0hz?=
 =?utf-8?B?NndXMHkxYjdwdlhqaW8rQjhDOUIvbDU4eVBSTEY1YzJhOG10cVptVjlVTjNL?=
 =?utf-8?B?blBCTlpWVEJza3hQMHdLL2V3dFF5UnJEQ05MbFVzUUxURXN6TUFPa1lpS3hU?=
 =?utf-8?B?YmNaZ01PS1RpSmZ6SmdaQkZXK0pEcHNmeSs5QVYxTEhETlZVVXNGWTU4UmEv?=
 =?utf-8?B?Z1FrN1h0QXhTbGdrVkk3dklGdUVQeGswSG9pbXYrS1V3d21vN2MxZDZzcjRT?=
 =?utf-8?B?QVVkd2JrcjVaT1hBaHE5bFRKOUhobUFhVG9yTm00bmg0MW04by9ONEZ1d2dT?=
 =?utf-8?Q?vaGsX5WkfRdxthfEDIFsMmwK1ovmCflBiQ+PA=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c44d10c8-256b-4408-b53d-08df64e09363
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:46:21.9695 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME0P300MB0767
Subject: [Buildroot] [PATCH v2 2/3] package/gstreamer1/gst1-shark: change
 download method to wget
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks to switching this package to meson-package, the common/ submodule,
which is only used by autotools, is no longer needed. Switch from git to
wget since submodule support is no longer required.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
Changes in v2:
- New in v2, split from patch 1 in v1.
- Link to v1: https://patch.msgid.link/SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
---
 package/gstreamer1/gst1-shark/gst1-shark.hash | 3 ++-
 package/gstreamer1/gst1-shark/gst1-shark.mk   | 6 ++----
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/package/gstreamer1/gst1-shark/gst1-shark.hash b/package/gstreamer1/gst1-shark/gst1-shark.hash
index 509d3444ad..ed3eff4132 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.hash
+++ b/package/gstreamer1/gst1-shark/gst1-shark.hash
@@ -1,4 +1,5 @@
-sha256  28817276848dcff7dcbf5ecd78a0b69f34d3dfcd08a07f5244d9405729f76b94  gst1-shark-v0.8.1-git4.tar.gz
+# Locally computed
+sha256  d6fdfca8523412a30ce1a942ddabcbaede440623b69c9bb480a1006f4a28a112  gst1-shark-0.8.1.tar.gz
 
 # Hashes for license files:
 sha256  6d191b8f1fa03cabced18b8e48fddbf960a19f965bed8491e76ed62238f92f0b  COPYING
diff --git a/package/gstreamer1/gst1-shark/gst1-shark.mk b/package/gstreamer1/gst1-shark/gst1-shark.mk
index f1e0e951c0..16ceeb016b 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.mk
+++ b/package/gstreamer1/gst1-shark/gst1-shark.mk
@@ -4,10 +4,8 @@
 #
 ################################################################################
 
-GST1_SHARK_VERSION = v0.8.1
-GST1_SHARK_SITE =  https://github.com/RidgeRun/gst-shark.git
-GST1_SHARK_SITE_METHOD = git
-GST1_SHARK_GIT_SUBMODULES = YES
+GST1_SHARK_VERSION = 0.8.1
+GST1_SHARK_SITE = $(call github,RidgeRun,gst-shark,v$(GST1_SHARK_VERSION))
 
 GST1_SHARK_LICENSE = LGPL-2.1+
 GST1_SHARK_LICENSE_FILES = COPYING

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
