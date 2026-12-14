Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808F5606A331
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mo2EQ434
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2F5080DF9;
	Mon, 14 Dec 2026 08:52:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 85iH6RpyrkgK; Mon, 14 Dec 2026 08:52:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C015480D35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797238348;
	b=FIcbTXORI/9jdeNHGYQ0db9sJNWzkrakyY4O11sQWpwJg9B8wEv91eWeT0Fwr4coWDYk
	 0l7WS2nu0UNnYpazElCjCNGXpsi66SR+DmfZB8IkQzT8AxGKHfv/o6einTNh+bay4HCdc
	 3DNw3uP6QbExlciBYaQqdPmrSYoJjDc5SIWlnTrZiiEnOMOdygnWl+pjg06xYLxXHJPSF
	 8WmJAqy6OYMMNEkhKqZ+YHkQ3YqDFElmeA5RxZQ3vWBk7ppM5K0uezA3uqgqJety7Jwkl
	 iBR39iEAZAqdEuEHCfiOk1W2yZBHqVq7e87tQqBahV7d4YWrvSRx+ORn57RFT0sG2SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797238348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Mime-Version:Date:Message-Id:Cc:To:X-Mailer:
	 References:In-Reply-To:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jp7xacIOoE8JjVtv6jaJ33fPIL9+ZMUMl5FXaoiHV24=;
	b=VbiN4Eb03LMNWzFzMAtkhYMFlOh0Kj+DNHvCHLPOUw6JH3j7ia5fUnE+DXEnMPfqgd4P
	 wBtQuk+dEwEpBm0MuR4ZgqTcSeE1A7sC5VTXUGbXXhcc7qEeq6zk746Hn4bTzaZpMnZFk
	 W/BN91XDjvWLn3zAsP8l4/T0GFQLzddsN1B8AsubLp2gkW2TG+KKezZGXKHBc8Qn1eDkv
	 hKFllRcNBi8bCgQiaSuPqo5EVJNXeUaIwzTwZTOsemPJZKG3kbLTwcEVz4zJQFZupb/cc
	 0vysNXFx/UL674esgN7zmIiWKo6z+DlSXY3rjZYG35koJhYWF4iK8M9+I1k0jyXk/tQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797238348;
	bh=jp7xacIOoE8JjVtv6jaJ33fPIL9+ZMUMl5FXaoiHV24=;
	h=Date:Cc:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Mo2EQ4344kIUAmdPfbW15PiL8EfZ++xUvwDiQrNBTrvUQ6s8nHgn/i0qt9xXNKVGS
	 +ETFyIsFeeUkEDQNtSL7M7+uGKzYNmF7+9dGWMbPXJ2I/Z00rV6hRlSHVRmBqChkwl
	 oAjmVpKcd2C+8rs/M3qFJSx9UM1e2UNEM5hImUgDo32rOS+Md1mG2rZFpyeKLQ7gv9
	 hmhR8dgsP3Ihqd90HTzGxEdfDY5/jvBWJWs+LFCxmaNxPbjVG1kyhCfGe+CliFHDCp
	 yIoNGGVovNjGHX/76ECoj6ra7NgWyqoeyI8pfgzWpZKwUdwD2ZEf6ZkrX1/+PBDJa6
	 pbY2T5d6/gmDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C015480D35;
	Mon, 14 Dec 2026 08:52:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ABAB44AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:52:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9C6B840121
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TH6ctya0YH4j for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 08:52:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1EE7B4009C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1EE7B4009C
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:52:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id ACF2DC0A2B1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:52:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 73C1660439;
 Mon, 14 Dec 2026 08:52:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0299E11ED10CF; Mon, 14 Dec 2026 09:52:19 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 14 Dec 2026 09:52:19 +0100
Message-Id: <DNKBTIZE57U6.3EJLJ0TVYI0TM@bootlin.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Francois Perrad"
 <francois.perrad@gadz.org>
To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>,
 <buildroot@buildroot.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
 <20261213-improve_top_makefile_snippet-v1-5-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-5-c0a049e63c79@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 5/5] docs/manual: add a default build target
 example in the top makefile example
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Alexis_Lothor=C3=A9_via_buildroot?= <buildroot@buildroot.org>
Reply-To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuIERlYyAxMywgMjAyNiBhdCAzOjUxIFBNIENFVCwgQWxleGlzIExvdGhvcsOpIHdyb3Rl
Ogo+IFRoZSB0b3AgbWFrZWZpbGUgZXhhbXBsZSBwcm92aWRlZCBpbiB0aGUgY3VzdG9taXphdGlv
biBpc29sYXRpb24gc2VjdGlvbgo+IGluIHRoZSBkb2N1bWVudGF0aW9uIG9ubHkgaGFuZGxlcyB0
aGUgZGVmY29uZmlnIGxvYWRpbmcgYnV0IG5vdCB0aGUKPiBidWlsZCBwYXJ0Lgo+Cj4gQWRkIGEg
c21hbGwgZ2VuZXJpYyBydWxlIHRvIGhhbmRsZSB0aGlzLiBUaGlzIGJhc2ljIGV4YW1wbGUgcmVs
aWVzIG9uIGEKPiBmZXcgYXNzdW1wdGlvbnMgdG8ga2VlcCBpdCBzaW1wbGUsIGJ1dCB0aG9zZSBj
YW4gYmUgYWRqdXN0ZWQgb25jZSB1c2Vycwo+IHN0YXJ0IGl0ZXJhdGluZyBvbiBpdDoKPiAtIHRo
ZSBtYWtlZmlsZSBoYW5kbGVzIGEgc2luZ2xlIHRhcmdldC9idWlsZAo+IC0gdGhlIHRhcmdldCBo
YXMgYSBkZWZjb25maWcgZmlsZSB3aXRoIGEgbWF0Y2hpbmcgcHJlZml4IChlZyBteV90YXJnZXQK
PiAgIC0+IG15X3RhcmdldF9kZWZjb25maWcpCj4gLSBhIGJ1aWxkIHN1Yi1kaXJlY3RvcnkgaXMg
Y3JlYXRlZCBmb3IgdGhlIHRhcmdldC4gSWYgdGhlIGRpcmVjdG9yeQo+ICAgZXhpc3RzLCBpdCBp
cyBjb25maWd1cmVkLCBvdGhlcndpc2Ugd2UgY3JlYXRlIGFuZCBjb25maWd1cmUgaXQuCj4gLSBp
dCBpcyB1cCB0byB1c2VycyB0byB1cGRhdGUgdGhpcyBleGFtcGxlIHRvIHN1cHBvcnQgbW9yZSBz
cGVjaWZpYwo+ICAgYnVpbGRyb290IGNvbW1hbmRzIChtZW51Y29uZmlnLCBzYXZlZGVmY29uZmln
LCA8cGFja2FnZT4tZGlyY2xlYW4sCj4gICBldGMpLCBvciB0byBydW4gdGhvc2UgY29tbWFuZHMg
bWFudWFsbHkgd2l0aCBgbWFrZSAtQyBvdXRwdXQvbXlfdGFyZ2V0Cj4gICA8Y29tbWFuZD5gCj4K
PiBXaGlsZSBhdCBpdCwgYWRkIGEgZ2VuZXJpYyBjbGVhbiB0YXJnZXQgdGhhdCBjb21wbGV0ZWx5
IGRyb3BzIHRoZSB3aG9sZQo+IG91dHB1dCBkaXJlY3RvcnkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBB
bGV4aXMgTG90aG9yw6kgPGFsZXhpcy5sb3Rob3JlQGJvb3RsaW4uY29tPgo+IC0tLQoKWy4uLl0K
Cj4gLSU6ICQoVEhJU19FWFRFUk5BTF9QQVRIKS9jb25maWdzLyUKPiAtCSQoTUFLRV9CVUlMRFJP
T1QpIE89JChPVVRQVVRfRElSKSAkQAo+ICskKE9VVFBVVF9CQVNFRElSKS8lOiAkKFRISVNfRVhU
RVJOQUxfUEFUSCkvY29uZmlncy8lX2RlZmNvbmZpZwo+ICsJJChNQUtFX0JVSUxEUk9PVCkgTz0k
QCAkKG5vdGRpciAkPCkKPiArCj4gKyU6ICQoT1VUUFVUX0JBU0VESVIpLyUKPiArCSQoTUFLRV9C
VUlMRFJPT1QpIE89JDwKCkkgcmVhbGl6ZSB0aGF0IG15IGV4YW1wbGUgaXNuJ3Qgc28gc21hcnQ6
IGlmIHRoZSBidWlsZCBmYWlscyBvciBpcwppbnRlcnJ1cHRlZCwgbWFrZSB0cmllcyB0byBkZWxl
dGUgdGhlIHByZXJlcXVpc2l0ZSwgc28gaXQgdHJpZXMgKGFuZApmYWlscykgdG8gZGVsZXRlIHRo
ZSBvdXRwdXQgZGlyZWN0b3J5LiBTZXR0aW5nIHRoZSAuY29uZmlnIGFzIGEKcHJlcmVxdWlzaXRl
IGluc3RlYWQgbGlrZWx5IGlzbid0IHRoZSBwcm9wZXIgc29sdXRpb24gbmVpdGhlciwgYmVjYXVz
ZQppdCB3b3VsZCBiZSBkZWxldGVkIGFzIHdlbGwgb24gYnVpbGQgZmFpbHVyZS9pbnRlcnJ1cHRp
b24uIEknbSB0aGlua2luZwphYm91dCBpbnRyb2R1Y2luZyBhIC5zdGFtcF9idWlsdCBhcyBwcmUt
cmVxdWlzaXRlIChzaW1pbGFyIHRvIHdoYXQKYnVpbGRyb290IGlzIGRvaW5nIGludGVybmFsbHkp
LgoKSSdsbCBwcmVwYXJlIGEgdjIgd2l0aCB0aGF0IHVwZGF0ZQoKQWxleGlzCj4gKwo+ICtjbGVh
bjoKPiArCXJtIC1yZiAkKE9VVFBVVF9CQVNFRElSKQo+ICAtLS0tCgoKCgoKLS0gCkFsZXhpcyBM
b3Rob3LDqSwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nCmh0
dHBzOi8vYm9vdGxpbi5jb20KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcK
aHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
