Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD9F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KChAA8Qv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA3BD81E62;
	Tue,  1 Dec 2026 18:37:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X8ZT_Nl5Lps6; Tue,  1 Dec 2026 18:37:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1270810D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796150278;
	b=KmW40TCW85dmvDgt4qPZC9u0aXTlruYyX0ZaerLgeav1kcXXIQSorHT68XMKVVSwd+Gr
	 UL/n75fftovtHmSlmiM0Uz2KMaASZyj7ITB8ItZylT19BQ/SK4kmyLEDk2eGEuoNqq1H+
	 RVHnYuQhy1jfriVZR5K+fTwO0kNwsTbYUyzKPydQW28EGFgl+5MOWPpcfrf42GgaCuJeM
	 ODELekw17rjo8e8ntSpBJYP97d2gaySEy2Ed8zqHIX1MbsiTAaMGaz538DE3Oym+RgpJ0
	 7Yft+6RSgyy8kMWrvZWKgX6ixb8RqvqZZDiC0vhG8xWF1buXAPhYmP1tWMkKxaUqc8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796150278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Cc:Message-ID:References:MIME-Version:Content-Disposition:
	 In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2jVcSx2kaib67fDrncjqngpRDIaxSKLzpXe4CebtmXc=;
	b=YJHiAd0rmg3Thg2KQ/39GQU9lFjzSP52g9DbujvsrjyK80WT7knKmqgd/nR4hNo9vENl
	 59TZbLY7kzbyFSuuibXb+X52ePR4HnaWmkhtCS61oit/4lz56W+ppZzfFhQXNM7wYmqBj
	 4KSTkxPhFgZwG8y3SAblgQopWTI8/QrRakJilNPELcaPXjbTI0j5EJU9IVJQPrDACL/0U
	 H3rkYtwn4IMi8ioIqT5NnZhsXOe2lrpVoDto7KxyC2VmDzy3cZi6iuYh2amKdDGtimmv0
	 xyfO/x/MJWNgrVrjUd+CBkLyCGPMx4uzKgPNnUSHG/Y19yrps3YboJNt4Y6+7l1+Dxw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796150278;
	bh=2jVcSx2kaib67fDrncjqngpRDIaxSKLzpXe4CebtmXc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KChAA8QvoPPkR2FqETAJ4brQIN/XBxwNOD5RAygCdqTFAMvVSqMT5tcUaWYG324kE
	 x2MUUiMqcQNcZs1LoYXYds8og7paKK72pPFb6LPzHmATs2bAcDj6eQzBrbHbiG+wwj
	 Y4Iyj628i7u0T/8QTdQJTYrFsVFKZpcyT6GtWgVwcTMnuCaKRuQ4HR3DtNOcUNSFVZ
	 zP3NsHsz0rofjJzRFk9JPc1YkDwxtd7cyoeRr3zvYee8xHUIxwamGbYkoy9/QJipua
	 oNMSaOrxXAC4KpGXQw8cSY0dqPK0ZMxnGrMaVd2LIqVnyDgs7rDUsJUFQHYyRMqZVe
	 qfHjoyUwfji6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1270810D8;
	Tue,  1 Dec 2026 18:37:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 25CD34E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1741B6089F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kz4n9EWwab93 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:37:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6539460799
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6539460799
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:54 +0000 (UTC)
Received: from L30177.local (unknown [78.241.214.214])
 (Authenticated sender: vjardin@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 870EE5FF88;
 Tue,  1 Dec 2026 19:37:43 +0100 (CET)
Date: Tue, 1 Dec 2026 19:37:40 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org
Message-ID: <aw8T9D7QdxzieeLd@L30177.local>
References: <20261201173330.2841118-1-maxime@leroys.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201173330.2841118-1-maxime@leroys.fr>
Subject: Re: [Buildroot] [PATCH 1/2] package/grout: add optional frr
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Vincent Jardin via buildroot <buildroot@buildroot.org>
Reply-To: Vincent Jardin <vjardin@free.fr>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF4aW1lLAoKTGUgMDEvMTIvMjYgMTg6MzMsIE1heGltZSBMZXJveSBhIMOpY3JpdCA6Cj4g
Z3JvdXQgY2FuIGJ1aWxkIGEgemVicmEgZGF0YXBsYW5lIHBsdWdpbiAoZHBsYW5lX2dyb3V0LnNv
KSBmb3IgRlJSLiBUaGUKPiBmcnIgbWVzb24gb3B0aW9uIGRlZmF1bHRzIHRvIGF1dG8sIHNvIHRo
ZSBwbHVnaW4gaXMgb25seSBidWlsdCB3aGVuCj4gZnJyLnBjIGlzIGZvdW5kIGluIHRoZSBzdGFn
aW5nIGRpcmVjdG9yeSwgd2hpY2ggZGVwZW5kcyBvbiB3aGV0aGVyIGZycgo+IGhhcHBlbnMgdG8g
YmUgYnVpbHQgYmVmb3JlIGdyb3V0Lgo+IAo+IEV4cGxpY2l0bHkgaGFuZGxlIHRoZSBvcHRpb25h
bCBmcnIgZGVwZW5kZW5jeS4KPiAKPiBGaXhlczogNWY2ZWIwODU1YTdkICgicGFja2FnZS9mcnI6
IGluc3RhbGwgaGVhZGVycyBvbiBzdGFnaW5nIikKPiBTaWduZWQtb2ZmLWJ5OiBNYXhpbWUgTGVy
b3kgPG1heGltZUBsZXJveXMuZnI+Cj4gLS0tCj4gVGVzdGVkIHdpdGggdGVzdC1wa2c6Cj4gICBC
UjJfUEVSX1BBQ0tBR0VfRElSRUNUT1JJRVM9eQo+ICAgQlIyX1BBQ0tBR0VfRFBESz15Cj4gICBC
UjJfUEFDS0FHRV9HUk9VVD15Cj4gICBCUjJfUEFDS0FHRV9GUlI9eQo+IAo+IHdpdGhvdXQgdGhp
cyBwYXRjaDogaHR0cHM6Ly9naXRsYWIuY29tL21heGltZS1sZXJveS9idWlsZHJvb3QvLS9waXBl
bGluZXMvMzEzNzkwMzU1MAo+IHdpdGggdGhpcyBwYXRjaDogICAgaHR0cHM6Ly9naXRsYWIuY29t
L21heGltZS1sZXJveS9idWlsZHJvb3QvLS9waXBlbGluZXMvMzEzNzkwNDA5Mwo+IAo+IE9uIGJv
b3RsaW4teDg2LTY0LWdsaWJjLCBib290bGluLWFhcmNoNjQtZ2xpYmMgYW5kIGFybS1hYXJjaDY0
LAo+IHBhY2thZ2VzLWZpbGUtbGlzdC50eHQgc2hvd3MgdGhhdCB0aGUgZm9sbG93aW5nIGZpbGUg
aXMgb25seSBpbnN0YWxsZWQKPiB3aXRoIHRoaXMgcGF0Y2g6Cj4gICAvdXNyL2xpYi9mcnIvbW9k
dWxlcy9kcGxhbmVfZ3JvdXQuc28KPiAKPiAgcGFja2FnZS9ncm91dC9ncm91dC5tayB8IDcgKysr
KysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCgpSZXZlaXdlZC1ieTogVmlu
Y2VudCBKYXJkaW4gPHZqYXJkaW5AZnJlZS5mcj4KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
