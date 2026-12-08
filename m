Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0ED606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 06:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s2tFAa2K;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=VKWyge/C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F3EA60A73;
	Tue,  8 Dec 2026 06:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uH83-3D7ikg9; Tue,  8 Dec 2026 06:15:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1AA0E6067C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796710512;
	b=mGkAzd7Y3yOL7czY5dZ8WgqegtnSvMtinLqCy42bF9TK78Mtpr8h3RhKjnaqoEX5b1rR
	 e7J6autxQtMmI6Wwwz2+F8dsekFbDG5CINlljEh1siK9I7PqESA7/oFFKLdJT1D1tQTOt
	 GYUaKEuflUpu8mFmsaapkcnsGsdbCj/ljf0H853qnA6eq/JsmfvCrk5H4e7X5woxHuAIB
	 2RQbizgclpLUu95IlSiJq5aRHmBaRGSMQedMj/qd3O3MddxcxNnRej1dU1bs+pOvbu7cy
	 7DfyVJEOknqp0rTSRaOBN1kUnqvSkHWuixzqKvfi1s+cAyfjbX++CV3wyOj48rQ3Yew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:From:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Date:To:CC:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=up1L4W8Xr4Qch3dTzOU3BnP3LEvtxy4WJPmHdulWGVE=;
	b=hZB0HSuMlEctIqfHFuHuho7wCyHP6EvCQlpvGR6tL3uVIQD4efI/3s78dtr1trriQRF/
	 TJ33RZap+FdRTAXjfLQnUWgRaXWUe4EAkzltBErALwx+S0VU82szAW/x6u3vprxcUbqKb
	 rwXQVAHAKKGdG2wdMXjHZByQ/1PkTyQGDkOUOe/D2Nu79K4SK0ulQtg3JGFVVhuWMNDOa
	 HFZ92GqVTmhuSHToFzr+G8mz9WYqmEFUbdG4qoCAplsv2Np3rxgSDFouKw5R6oholEK7e
	 SF/jBVjYkBjamMz0vWc3jVAeryLcG89ECSNAL9zz5/a3uW6ouyBIODTK0o5wg2zzRjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796710512;
	bh=up1L4W8Xr4Qch3dTzOU3BnP3LEvtxy4WJPmHdulWGVE=;
	h=From:Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s2tFAa2KWbXANiUTxZwy2h8Jwjkcrh4OvhRGeJjX0jO/vKkkkuVJ96Y4vrFWZLijs
	 aOsAkzjDd8hofoImyoSEqEMW4ReTtnSxtKINSYt7sWJMHvuvqekC+Bmz1JYbgLLVkR
	 SiRl+LfiF7oQstyXqSALzKP7hGOJ6m73Wc3pCTgc7xTJZ8Pz4tIwP1tKqsVTZC0aFk
	 geHxFbmkOdygP1trymgVqVn6gadfg4scZh9lMZkWu4tnsbZ0re/o6lqhmmpcQet3k9
	 GmvpuiYMnsr/HQjfG0Y0poodgBxqX5zXbQnBLHqRcv20myAsDkBkYdwQLonoZmcRQ3
	 Pv6g3ZaDBoOAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AA0E6067C;
	Tue,  8 Dec 2026 06:15:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E57322FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:15:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB91040582
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:15:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 26yJ2N3iJb5v for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 06:15:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C84A405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.12.210.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.210.124;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=VKWyge/C
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.210.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C84A405D7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796710509; x=1828246509;
 h=date:to:cc:subject:message-id:references:mime-version:
 in-reply-to:content-transfer-encoding:from;
 bh=8AeG+MMWBq5z5X4/cayJjdrg7uWDue/a7tbyuQuspc0=;
 b=VKWyge/CdAxgKyjAtXWMncARIs2oUvOHsSRgYkykki9ZqifzGuj2l1RS
 ho+tG4f9rZ3ujQx1amjntDEs5Bn0QVakhwPMRKxhx55bsuUt8gXMkmDBf
 44UHjksWNaSUZd6HIdsuNDyx19qP6ILvZp8n1+R72THYdujbJPfqQo3FN
 dO9YUyUYiTyMnBuPX0o/bOLkFSSgMpbVaW28JRa3Uw6j/eJE9WubwxMqB
 UwuNtZx3wf9dvbzS3NyZUqMmWp2DOmctn7wnyHxTSXPLlcDihPUtJqGnb
 R2kW0bQSvD2qX7idZf5oWFwDpyAMG6TldzgDSLZTXat84TDUDnJMz99JR Q==;
X-CSE-ConnectionGUID: DvZLqB/US363R7NUB7HoNA==
X-CSE-MsgGUID: iHq9G2PvRr2IDr2PhKfoZQ==
Received: from unknown (HELO opfedv1rlp0b.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 08 Dec 2026 07:15:05 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0b.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:15:05 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57;
 Tue, 8 Dec 2026 07:15:04 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 08 Dec 2026 07:15:03 +0100
From: yann.morin@orange.com
X-CSE-ConnectionGUID: pVZLZtkLTQqGe8ReJo7vZg==
X-CSE-MsgGUID: ZRd+bu9TR5SlmV309F7CIA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; d="scan'208";a="511318180"
Date: Tue, 8 Dec 2026 07:15:03 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
CC: <buildroot@buildroot.org>, Vincent Fazio <vfazio@xes-inc.com>
Message-ID: <axegZ0Cw8liccoGY@yd-6wlzhs3>
References: <cover.1789706718.git.yann.morin@orange.com>
 <71588ea1ac7d7cc7f5f5f30fcb9c02e84ec12ccd.1789706718.git.yann.morin@orange.com>
 <4dd1173c-9f9f-4285-b3c2-bff2d147a140@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4dd1173c-9f9f-4285-b3c2-bff2d147a140@bubu1.eu>
X-ClientProxiedBy: OPE16NORMBX503.corporate.adroot.infra.ftgroup
 (10.115.26.27) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: Re: [Buildroot] [PATCH 2/2 v2] support/scripts/size-stats: properly
 assign pre-compiled .pyc files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TWFyY3VzLCBBbGwsCgpPbiAyMDI2LTEyLTA4IDA0OjA3ICswMTAwLCBNYXJjdXMgSG9mZm1hbm4g
c3Bha2UgdGh1c2x5Ogo+IE9uIDkvMTgvMjYgMDY6NDUsIHlhbm4ubW9yaW5Ab3JhbmdlLmNvbSB3
cm90ZToKPiA+IEZyb206ICJZYW5uIEUuIE1PUklOIiA8eWFubi5tb3JpbkBvcmFuZ2UuY29tPgo+
ID4gU2luY2UgY29tbWl0IDNmZWQ0MjQ1NjY5MyAocGFja2FnZS9weXRob24zOiB1c2UgdGhlIHBy
b3ZpZGVkIHB5Ywo+ID4gY29tcGlsZXIpLCB3ZSBhYmlkZSBieSB0aGUgUEVQIDMxNDcgZ3VpZGVs
aW5lcyBvbiB3aGVyZSB0aGUgcHljIGZpbGVzCj4gPiBhcmUgbG9jYXRlZC4gSW4gcHJhY3RpY2Us
IHRoaXMgbWVhbnMgdGhhdDoKWy0tU05JUC0tXQo+ID4gQWRkIHN1cHBvcnQgZm9yIHRoaXMgbGF5
b3V0IGluIHRoZSBzaXplLXN0YXRzIHNjcmlwdC4KWy0tU05JUC0tXQo+IFRoaXMgYXBwcm9hY2gg
aGFzIG9uZSBhbm5veWluZyBwcm9ibGVtOiBUaGlzIHNjcmlwdCBpcyBleGVjdXRlZCBieSB0aGUK
PiBzeXN0ZW0gcHl0aG9uLCB3aGljaCBpbiBteSBjYXNlIGlzIHN0aWxsIHB5dGhvbiAzLjE0LCB3
aGlsZSBpdCBuZWVkcyB0byB3b3JrCj4gd2l0aCB0aGUgaG9zdC90YXJnZXQgcHl0aG9uIGxheW91
dCwgd2hpY2ggaXMgY3VycmVudGx5IGF0IDMuMTUuCj4gU28gdGhpcyBjYW4gb25seSBldmVyIGFj
Y2lkZW50YWxseSBtYXRjaCwgdW5sZXNzIHdlIHJ1biB0aGlzIHVuZGVyCj4gaG9zdC1weXRob24g
KHdoaWNoIGlzIGFsbCBraW5kcyBvZiBiYWQpLCBpZiBJJ20gdW5kZXJzdGFuZGluZyB0aGlzCj4g
Y29ycmVjdGx5PwoKRGFuZywgSSBtaXNzZWQgdGhhdC4uLiBTbywgbGV0cyB0aGluZyBmb3IgYSBt
aW51dGUgKG15IGNvZmZlZSBoYXMgc3RpbGwKbm90IGtpY2tlZCBpbiwgc28gYmVhciB3aXRoIG1l
KS4uLgoKTGV0J3MgcmVtZW1iZXIgdGhhdCAucHljIGZpbGVzIGFyZSBidWlsdCB1c2luZyBob3N0
LXB5dGhvbiAobm90IHRoZSBob3N0CnB5dGhvbiwgY29uZnVzaW5nLCBlaD8pLCBzZWUgc2VlIHBh
Y2thZ2UvcHl0aG9uMy9weXRob24zLm1rQDI2OCAuCgpTbywgaWYgd2UgaGF2ZSAucHljIGZpbGVz
IGluIHRoZSB0YXJnZXQsIHRoZW4gaXQgbWVhbnMgd2UgZGlkIGJ1aWxkCmhvc3QtcHl0aG9uIGFz
IHdlbGwuIFNvLCB3ZSBjYW4gcnVuIHNpemUtc3RhdHMgdXNpbmcgaG9zdC1weXRob24uCgpJZiB3
ZSBkbyBub3QgaGF2ZSBob3N0LXB5dGhvbiwgdGhlbiB3ZSBjYW4ndCBoYXZlIC5weWMgZmlsZXMs
IHRodXMgd2UKd29uJ3QgbmVlZCB0aGUgYXNzb2NpYXRpb24gZnJvbSAucHkgZmlsZXMuIEFuZCBz
byB3ZSBjYW4gcnVuIHdpdGggdGhlCmhvc3QgcHl0aG9uLgoKV2hhdCBhYm91dCB0aGlzIHRvdGFs
bHktdW50ZXN0ZWQtYW5kLXdoaXBwZWQtYXQtNi01MC1pbi10aGUtbW9ybmluZwpwYXRjaGxldDoK
CiAgICBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUgYi9NYWtlZmlsZQogICAgaW5kZXggNDJhYzMxZjA3
Yy4uMWY2YTI3NmI5YSAxMDA2NDQKICAgIC0tLSBhL01ha2VmaWxlCiAgICArKysgYi9NYWtlZmls
ZQogICAgQEAgLTkyMiw2ICs5MjIsNyBAQCBncmFwaC1kZXBlbmRzOiBncmFwaC1kZXBlbmRzLXJl
cXVpcmVtZW50cwogICAgIC5QSE9OWTogZ3JhcGgtc2l6ZQogICAgIGdyYXBoLXNpemU6CiAgICAg
CSQoUSlta2RpciAtcCAkKEdSQVBIU19ESVIpCiAgICArCSQoaWYgJChCUjJfUEFDS0FHRV9QWVRI
T04zKSwkKEhPU1RfRElSKS9iaW4vcHl0aG9uJChQWVRIT04zX1ZFUlNJT05fTUFKT1IpLHB5dGhv
bjMpIFwKICAgICAJJChRKSQoVE9QRElSKS9zdXBwb3J0L3NjcmlwdHMvc2l6ZS1zdGF0cyAtLWJ1
aWxkZGlyICQoQkFTRV9ESVIpIFwKICAgICAJCS0tZ3JhcGggJChHUkFQSFNfRElSKS9ncmFwaC1z
aXplLiQoQlJfR1JBUEhfT1VUKSBcCiAgICAgCQktLWZpbGUtc2l6ZS1jc3YgJChHUkFQSFNfRElS
KS9maWxlLXNpemUtc3RhdHMuY3N2IFwKCj4gSSB0aGluayB0aGUgY2xlYW5lc3Qgc29sdXRpb24g
aGVyZSBjb3VsZCBiZSBhY3R1YWxseSBkb2luZyB0aGUKPiBzb3VyY2VfZnJvbV9jYWNoZSgpIGxv
b2t1cCAobm90IGNhY2hlX2Zyb21fc291cmNlKSB3aGVuIHdlIGVuY291bnRlciBhIC5weWMKPiBm
aWxlIGluIHRoZSB0cmVlIChpbiBidWlsZF9wYWNrYWdlX3NpemUoKSkuIElmIHRoYXQgZ2l2ZXMg
dXMgYSBmaWxlIHRoYXQKPiBiZWxvbmdzIHRvIGEgcGFja2FnZSB3ZSBhdHRyaWJ1dGUgaXQgdG8g
dGhhdCBwYWNrYWdlLCBvdGhlcndpc2Ugd2UgZmFsbCBiYWNrCj4gdG8gdGhlIGV4aXN0aW5nIHdh
cm5pbmcgIlggaXMgbm90IHBhcnQgb2YgYW55IHBhY2thZ2UiLgo+IAo+IFRoZSBvbmx5IG5vdCBz
byBuaWNlIHBhcnQgYWJvdXQgdGhpcyBpcyB0aGVuIHRoYXQgd2UgaGF2ZSB0d28gY29tcGxldGVs
eQo+IHVucmVsYXRlZCBwbGFjZXMgaW4gdGhlIGZpbGUgdGhhdCBkZWFsIHdpdGggLnB5YyBmaWxl
cyAoYmVjYXVzZSB0aGlzIHdvdWxkCj4gbmVlZCB0byBiZSBhZGRlZCBpbiBhZGRpdGlvbiB0byB0
aGUgZXhpc3RpbmcgLnB5YyBsb2dpYyBpbiBhZGRfZmlsZSgpIGFuZAoKV2VsbCwgd2UgY291bGQg
bW92ZSB0aGUgZXhpc3RpbmcgbGVnYWN5IC5weWMgY2hlY2sgdG9nZXRoZXIgd2l0aCB0aGUgbmV3
Cm9uZSwgYW5kIGZvciAucHljIGZpbGVzLCBjaGVjayBpZiB3ZSBoYXZlIGEgZmlsZSB3aXRob3V0
IHRoZSB0cmFpbGluZyAnYycKb3Igd2l0aCB0aGUgc291cmNlX2Zyb21fY2FjaGUoKS4uLgoKPiB0
aGUgbmljZSBnZXRfYXNzb2NpYXRlZF9maWxlcygpIHJlZmFjdG9yIGRvZXNuJ3QgbWFrZSBzZW5z
ZSBhbnltb3JlLgoKVGhhdCdkIGJlIGEgZGlmZmVyZW50IGJ1dCB2ZXJ5IHNpbWlsYXIgcmVmYWN0
b3IuCgo+ID4gKyAgICAgICAgIyBpbXBvcnRsaWIuX2Jvb3RzdHJhcF9leHRlcm5hbC5jYWNoZV9m
cm9tX3NvdXJjZSgpIHdvcmtzIG9uIHRoZQo+IChJZiB5b3UgZW5kIHVwIHNlbmRpbmcgYW5vdGhl
ciB2ZXJzaW9uLCB1c2UgaW1wb3J0bGliLnV0aWwgaW5zdGVhZCBvZiB0aGUKPiBwcml2YXRlIGlt
cG9ydGxpYi5fYm9vdHN0cmFwX2V4dGVybmFsLikKCkluZGVlZCwgd2h5IGRpZCBJIG5vdCBkbyB0
aGF0PwoKVGhhbmtzIGZvciB0aGUgZmVlZGJhY2shCgpSZWdhcmRzLApZYW5uIEUuIE1PUklOLgoK
LS0gCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIOKVreKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrgrila3ilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQgICAgICAgXyAgIPCfjJXilJzi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDila4K
4pSCICBZYW5uIEUuIE1PUklOICDilIIgUmVhbC1UaW1lIEVtYmVkZGVkIOKUgiAgICBfXy8gKSAg
ICDilIIgLyJcIEFTQ0lJIFJJQkJPTiDilIIK4pSCICAgICAgICAgICAgICAgICDilIIgU29mdHdh
cmUgIERlc2lnbmVyIOKUgiAgXy8gLSAvJyAgICDilIIgXCAvIENBTVBBSUdOICAgICDilIIK4pSC
ICszMyA2MzguNDExLjI0NSDilbDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilKQgKF8gICAgYC0tLCAg4pSCICBYICBBR0FJTlNUICAg
ICAg4pSCCuKUgiB5YW5uLm1vcmluIChhdCkgb3JhbmdlLmNvbSAgICAgICAgICAg4pSCXz0iICAg
ICwtLScgIOKUgiAvIFwgSFRNTCBNQUlMICAgIOKUggrilbDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQgICAgICAvICAgICAg4pSc4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pWvCiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIOKVsOKUgOKUgOKUgOKUgOKUgOKU
tOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18NCkNlIG1lc3NhZ2UgZXQgc2VzIHBpZWNlcyBqb2ludGVzIHBl
dXZlbnQgY29udGVuaXIgZGVzIGluZm9ybWF0aW9ucyBjb25maWRlbnRpZWxsZXMgb3UgcHJpdmls
ZWdpZWVzIGV0IG5lIGRvaXZlbnQgZG9uYw0KcGFzIGV0cmUgZGlmZnVzZXMsIGV4cGxvaXRlcyBv
dSBjb3BpZXMgc2FucyBhdXRvcmlzYXRpb24uIFNpIHZvdXMgYXZleiByZWN1IGNlIG1lc3NhZ2Ug
cGFyIGVycmV1ciwgdmV1aWxsZXogbGUgc2lnbmFsZXINCmEgbCdleHBlZGl0ZXVyIGV0IGxlIGRl
dHJ1aXJlIGFpbnNpIHF1ZSBsZXMgcGllY2VzIGpvaW50ZXMuIExlcyBtZXNzYWdlcyBlbGVjdHJv
bmlxdWVzIGV0YW50IHN1c2NlcHRpYmxlcyBkJ2FsdGVyYXRpb24sDQpPcmFuZ2UgZGVjbGluZSB0
b3V0ZSByZXNwb25zYWJpbGl0ZSBzaSBjZSBtZXNzYWdlIGEgZXRlIGFsdGVyZSwgZGVmb3JtZSBv
dSBmYWxzaWZpZS4gTWVyY2kuDQoNClRoaXMgbWVzc2FnZSBhbmQgaXRzIGF0dGFjaG1lbnRzIG1h
eSBjb250YWluIGNvbmZpZGVudGlhbCBvciBwcml2aWxlZ2VkIGluZm9ybWF0aW9uIHRoYXQgbWF5
IGJlIHByb3RlY3RlZCBieSBsYXc7DQp0aGV5IHNob3VsZCBub3QgYmUgZGlzdHJpYnV0ZWQsIHVz
ZWQgb3IgY29waWVkIHdpdGhvdXQgYXV0aG9yaXNhdGlvbi4NCklmIHlvdSBoYXZlIHJlY2VpdmVk
IHRoaXMgZW1haWwgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdGhlIHNlbmRlciBhbmQgZGVsZXRl
IHRoaXMgbWVzc2FnZSBhbmQgaXRzIGF0dGFjaG1lbnRzLg0KQXMgZW1haWxzIG1heSBiZSBhbHRl
cmVkLCBPcmFuZ2UgaXMgbm90IGxpYWJsZSBmb3IgbWVzc2FnZXMgdGhhdCBoYXZlIGJlZW4gbW9k
aWZpZWQsIGNoYW5nZWQgb3IgZmFsc2lmaWVkLg0KVGhhbmsgeW91LgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1
aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2J1aWxkcm9vdAo=
