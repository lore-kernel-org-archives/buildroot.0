Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F359606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 01:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UqM7U1d4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02EFC607F3;
	Tue,  1 Dec 2026 01:03:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLXvUn_5r9Dy; Tue,  1 Dec 2026 01:03:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 19202607EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796087018;
	b=CjTBbiKxiUidAm8rSnZGObzC89xr8hY5JabrqfIJr1WxbB9StHDCqfgxfWxRKwxL5c0h
	 +o8xci9w/eAO+UlAQ/ovRkzTxTu8w6eCBLn9YgAaeY1/OHFoP8T0/0XMFInDeeib6SAXR
	 StzAHahQQKueLZ9pXMnRd29mmEtmq7Ncys99wzOVCt4yE89QuM2gZ6aw6uZVo0z9jh0m2
	 k754q+s3zY4dBJ6k5SRjrqUqAM0wlJukA9+dqjMf6cwKTCZpjX0QIVw6B7b0BM8/BcTnX
	 2RtuzDStoK8Zv8CadcPEdQi2blV6TiB9PGj32zK/u1jJRBqVfoTIuRWzLcColYTpbqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796087018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=GAFMh/wGCVCV/o/81dtNHLhmns5Y20obg37rCO87rB0=;
	b=aHqZlyLk3qU/ncledTNsXfICUVOMijBaEEvzXOWVhBN+3zhd868BPJN38siCuvngUZ18
	 cZVoTm/d7yOnlvekc4hCidEkQoLz8T9vEV5/1rRBrxNjcmeHWfmqw9Bzv+NGujmyEjSJp
	 +XuNFITRWX49cI3AVS2rKWoFzjljykzhmD2SGbuy+bBZmKRTUydf7S9MDXeMA8beBdQlP
	 2gBapVkzIQP1WiF921SddAMWZm5PFObWybnRH4Jar7aPUcwaDk1199lDhWh9xB0TVlQuL
	 itYfTFwJAkeU7ek/u3d+A+gDbecZBqNHdgNmxyGGRcIWnOsH3V7SCiJp2f2EjgFPXIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796087018;
	bh=GAFMh/wGCVCV/o/81dtNHLhmns5Y20obg37rCO87rB0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UqM7U1d49zVkeqm26iFP3NmKR3qzJHUuNs+HieVBILt9muQndJ6gwJrY/uFtyeHvH
	 uM1CzrCyCKicb6POq3fBlQwxvoBjmL3d3K0auNV1U6huDwCIKauytFwiIRA+kr0FFX
	 MtoB53D2NriHMF8UicnbtPDFLUMz/kZYqoNX7Y7ij/lq99hrlIufkuY/BtXEwsgPpV
	 ZZe5mx5GG0CSIvbewp9fAlfnpKEcUMhyBA5IsV5b/cpexJeFPJZwvtzVNYyAozkjJ+
	 PODqVwQpdpW+1mTeMYHXAwTxt9Tdy57a5Vjs05Ufd1Wx3uhorDrETmUqYWaqx1diQg
	 jaGy8EM/yM3tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19202607EA;
	Tue,  1 Dec 2026 01:03:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A7B9B373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:03:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 992504071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:03:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y5yrxzlpK_cy for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 01:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 957ED406DE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 957ED406DE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:03:33 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id BC7162C82422;
 Tue, 01 Dec 2026 02:03:31 +0100 (CET)
Message-ID: <d8d2016a-108a-4b12-99e0-865938bdffda@bubu1.eu>
Date: Tue, 1 Dec 2026 02:03:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>
References: <20261105100736.3688772-1-fiona.klute@gmx.de>
 <b79081ed-ac72-4611-b661-a4724e6a9854@bubu1.eu>
 <68bbf010-7530-4558-bbe1-31ea4be94b96@gmx.de>
Content-Language: en-US
In-Reply-To: <68bbf010-7530-4558-bbe1-31ea4be94b96@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/systemd: support building for
 musl target
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmlvbmEsCgpPbiAxMS8yOS8yNiAyMDo1OCwgRmlvbmEgS2x1dGUgd3JvdGU6Cj4gSGkgTWFy
Y3VzLAo+IAo+IHRoYW5rcyBmb3IgcmV2aWV3aW5nLiBQYXRjaCB2MiB3aWxsIGZvbGxvdyBzaG9y
dGx5IChhc3N1bWluZyB0ZXN0IHJ1biAKPiBwYXNzZXMpLgo+IApbLi4uXQo+Pgo+Pj4gK8KgwqDC
oCBkZXBlbmRzIG9uIEJSMl9UT09MQ0hBSU5fVVNFU19HTElCQwo+Pgo+PiBVc3VhbGx5IHdlIGhh
dmUgY29tbWVudCBmb3IgZXZlcnl0aGluZyB0aGF0IGRlcGVuZHMgb24gYSBsaWJjIGNob2ljZSAK
Pj4gaWYgaXQncyBub3QgYXZhaWxhYmxlLCBzbzoKPj4KPj4gY29tbWVudCAibXlob3N0bmFtZSBO
U1MgcGx1Z2luIG5lZWRzIGEgZ2xpYmMgdG9vbGNoYWluIiBkZXBlbmRzIG9uICEgCj4+IEJSMl9U
T09MQ0hBSU5fVVNFU19HTElCQwo+Pgo+PiAoQSBiaXQgcG9pbnRsZXNzL3JlZHVuZGFudCBmb3Ig
dGhpcyBzcGVjaWZpYyBvcHRpb24sIGJ1dCBpdCdzIGFwcGxpZWQgCj4+IGNvbnNpc3RlbnRseSBz
byBmYXIgYWNyb3NzIHRoZSB0cmVlLCBzbyB3ZSBtaWdodCBhcyB3ZWxsIGFkZCBpdCBoZXJlIAo+
PiBhcyB3ZWxsLikKPiAKPiBJJ20gZ29pbmcgdG8gYWRkIG9uZSBjb21tZW50IGFib3V0IE5TUyBz
dXBwb3J0LiBJdCBtaWdodCBiZSBhIGJpdCAKPiB1bnVzdWFsLCBidXQgaGF2aW5nIGZvdXIgdmFy
aWF0aW9ucyBvZiBpdCBpbiB0aGUgbWVudSB3b3VsZCBiZSBhbm5veWluZyAKPiBhbmQgbWlnaHQg
c3RpbGwgbGVhdmUgcGVvcGxlIHNlYXJjaGluZyBmb3IgdGhpbmdzIHRoYXQgZG9uJ3QgaGF2ZSAK
PiBzZXBhcmF0ZSBvcHRpb25zIChuc3Mtc3lzdGVtZCwgbnNzLXJlc29sdmUsIG5zcy1teW1hY2hp
bmVzKS4gQWxzbyB0aGUgCj4gcmVtYXJrIHlvdSBjaXRlZCBhYm91dCBob21lZCBldGMuIGFkZHMg
ImFuZCBzbyBvbiIsIHNvIGl0J3MgcHJvYmFibHkgCj4gZ29vZCB0byBwb2ludCBvdXQgdGhlIHBy
aW5jaXBsZS4KCkknZCBiZSBmaW5lIHdpdGggb25lIGNvbW1lbnQgZm9yIGFsbCB0aGUgbnNzLXBs
dWdpbnMgaGVyZSwgYnV0IHdlIG9ubHkgCmV4cG9zZSBvbmUgb2YgdGhlbSBhbnl3YXkgaW4ga2Nv
bmZpZywgc28gdW5sZXNzIHRoYXQgY2hhbmdlcy4uLiB0aGF0IApjb21tZW50IGNhbiBiZSBzcGVj
aWZpYyBmb3IgdGhlIG9uZSBwbHVnaW4gd2UgaGF2ZSBhbiBvcHRpb24gZm9yLgoKRm9yIGhvbWVk
LCBuc3Jlc291cmNlZCBhbmQgdXNlcmRiZCwgSSB0aGluayBpdCB3b3VsZCBiZSBwcmVmZXJhYmxl
IHRvIApqdXN0IGZvbGxvdyB0aGUgcGF0dGVybiBvZiBvbmUgY29tbWVudCBwZXIgZGlzYWJsZWQg
b3B0aW9uLgoKQXMgZm9yIGRvY3VtZW50aW5nIHRoZSBwcmluY2lwbGUsIG1heWJlIHdlIHNob3Vs
ZCBhZGQgYSBwYXJhZ3JhcGggYWJvdXQgCnN5c3RlbWQrbXVzbCB0byBvdXIgZG9jcz8KCkl0IGNv
dWxkIHByZXR0eSBtdWNoIGJlIGEgY29weSBvciBwYXJhcGhyYXNpbmcgb2YgdGhlIHN5c3RlbWQg
TkVXUyBlbnRyeSAKKyB0aGUgb3RoZXIgZW50cnkgdGhhdCBtZW50aW9ucyB0aGUgbXVzbCBtaW5p
bXVtIHZlcnNpb24gKHdoaWNoIHdlIGhhdmUgCm5vIGdvb2Qgd2F5IG9mIGVuZm9yY2luZywgc28g
YW55b25lIHVzaW5nIHByZWJ1aWx0IG11c2wgc3RhYmxlIHRvb2xjaGFpbiAKd2lsbCBoaXQgYSBi
dWlsZCBlcnJvcihJIHRoaW5rIGF0IGxlYXN0PykuIFdlIGNhbiBhdCBsZWFzdCBhZGQgdGhhdCAK
Y29uZGl0aW9uIHRvIHRoZSBkb2NzLgoKSSBjYW4gZG8gdGhlIGtjb25maWcgY2hhbmdlIHdoZW4g
YXBwbHlpbmcsIGlmIHlvdSBhZ3JlZSwgYW5kIHdlIGNhbiBkbyAKdGhlIGRvY3MgYWRkaXRpb24g
bGF0ZXIuIE9yIHlvdSBjYW4gc2VuZCBhIHYzLCBJJ20gZmluZSB3aXRoIGJvdGguCgpbLi4uXQpC
ZXN0LApNYXJjdXMKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczov
L2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
