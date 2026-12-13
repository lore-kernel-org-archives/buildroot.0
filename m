Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC83B606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dc3RzYip
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B338D6067C;
	Sun, 13 Dec 2026 14:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcT0UnL3HGPo; Sun, 13 Dec 2026 14:52:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 892BC6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173545;
	b=plHOn3LpWOtg8vDgo16tcXh5kcQbm5rK2pNpnW2fDguBE4NLE0aTDq/1dG0v2Uq+IG1+
	 KwZqFXXDxVWJ5Kb6KTxCSHSRXz2RUm7yYXnvU8PuMiMe2uHwOxLsLlCq3c4IxgM9NrrMQ
	 vg7VYHCyjnua2g8uqHiMJmGXBmON8WnA8/0qWGDOq30C66qUGVzyGABR+ir+drDcCENGh
	 n4tBbIEI57c8No7eqn7aXqd+ZO8LvS/nGf/6wNO0CUS62MrcWBxvS7CezIyK1iNTev7mH
	 jdayktJQomsIjM2LFWWicBm6o2e4dRPJc5EZYR50h1sFteJI2I21a0fG60hHjw1Wy3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173545;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iOR3f3VzuNp002nAvaQzo961S6Fu86U1+tQRT+5VpnE=;
	b=HCNEQ+ZeM7WCDyj3TkaFvlITifj72X6/CxdT0hK2ztYZ2p8Z68oFirvOkdKp/Gch2ijf
	 QPA5jc/oR/FbGWIVNjzN4qlJAN9+yleuYNdraGoTlWz4/ZkhPUGP6QC9FoSBmBNYMJpSm
	 9T5HWmkpg7j3zQL4WdemdYP3wns5eiy6BlHJheT8GkYIghNtw6ywAkisPP3pRGODDzun4
	 ip7gbjigEaphX2OeF7rmjJTROkoqMC32IOFeESp7yaJzp0IniNXfRRL46dp8bXJ4m2iNb
	 O2fMA1wt7fbsvPHuardsqa1m3XJjwGKG5s/okaEjctOB171R5obFQ/oYUz9Fkae6Ssg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173545;
	bh=iOR3f3VzuNp002nAvaQzo961S6Fu86U1+tQRT+5VpnE=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dc3RzYipU6KR9f+nDnxJcpFgJbvTtslgdoSqKOjeZpqGsY51KYJBgiXXGIN1ub3Ao
	 TjjO7tySUDC0uN7/r93EMAXiQkh3dBjko6uydNHOtSw/xwz7F3qaB3GV4BpcMxCnL8
	 sD9O6OzhyRles2Q/31dU5BxKAg+FDfLOVQt1D+NoDUpHL6iCVodajRmKt30XHI+SIy
	 w9GSGwTE+4uWmcMC0NWMuJo4UfzrflRPXjcCT/CIQ7i9fiJBmYsFobJndfAqjDmZlL
	 46+U0ZSkwlJmKE5xAuSw2zuwDLMME0XxgvqJQdLUQc22FE10hdCRaTBOPe48Wrlvzg
	 nrqfHQzZdJaeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 892BC6067D;
	Sun, 13 Dec 2026 14:52:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9E9A364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BBC2180C8E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soSkKw5ooZZG for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC96680C84
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC96680C84
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 29DFAC0A2A5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4F94860887;
 Sun, 13 Dec 2026 14:52:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8D7D511ED0630; Sun, 13 Dec 2026 15:52:15 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-improve_top_makefile_snippet-v1-5-c0a049e63c79@bootlin.com>
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 5/5] docs/manual: add a default build target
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHRvcCBtYWtlZmlsZSBleGFtcGxlIHByb3ZpZGVkIGluIHRoZSBjdXN0b21pemF0aW9uIGlz
b2xhdGlvbiBzZWN0aW9uCmluIHRoZSBkb2N1bWVudGF0aW9uIG9ubHkgaGFuZGxlcyB0aGUgZGVm
Y29uZmlnIGxvYWRpbmcgYnV0IG5vdCB0aGUKYnVpbGQgcGFydC4KCkFkZCBhIHNtYWxsIGdlbmVy
aWMgcnVsZSB0byBoYW5kbGUgdGhpcy4gVGhpcyBiYXNpYyBleGFtcGxlIHJlbGllcyBvbiBhCmZl
dyBhc3N1bXB0aW9ucyB0byBrZWVwIGl0IHNpbXBsZSwgYnV0IHRob3NlIGNhbiBiZSBhZGp1c3Rl
ZCBvbmNlIHVzZXJzCnN0YXJ0IGl0ZXJhdGluZyBvbiBpdDoKLSB0aGUgbWFrZWZpbGUgaGFuZGxl
cyBhIHNpbmdsZSB0YXJnZXQvYnVpbGQKLSB0aGUgdGFyZ2V0IGhhcyBhIGRlZmNvbmZpZyBmaWxl
IHdpdGggYSBtYXRjaGluZyBwcmVmaXggKGVnIG15X3RhcmdldAogIC0+IG15X3RhcmdldF9kZWZj
b25maWcpCi0gYSBidWlsZCBzdWItZGlyZWN0b3J5IGlzIGNyZWF0ZWQgZm9yIHRoZSB0YXJnZXQu
IElmIHRoZSBkaXJlY3RvcnkKICBleGlzdHMsIGl0IGlzIGNvbmZpZ3VyZWQsIG90aGVyd2lzZSB3
ZSBjcmVhdGUgYW5kIGNvbmZpZ3VyZSBpdC4KLSBpdCBpcyB1cCB0byB1c2VycyB0byB1cGRhdGUg
dGhpcyBleGFtcGxlIHRvIHN1cHBvcnQgbW9yZSBzcGVjaWZpYwogIGJ1aWxkcm9vdCBjb21tYW5k
cyAobWVudWNvbmZpZywgc2F2ZWRlZmNvbmZpZywgPHBhY2thZ2U+LWRpcmNsZWFuLAogIGV0Yyks
IG9yIHRvIHJ1biB0aG9zZSBjb21tYW5kcyBtYW51YWxseSB3aXRoIGBtYWtlIC1DIG91dHB1dC9t
eV90YXJnZXQKICA8Y29tbWFuZD5gCgpXaGlsZSBhdCBpdCwgYWRkIGEgZ2VuZXJpYyBjbGVhbiB0
YXJnZXQgdGhhdCBjb21wbGV0ZWx5IGRyb3BzIHRoZSB3aG9sZQpvdXRwdXQgZGlyZWN0b3J5LgoK
U2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90aG9yZUBib290bGluLmNv
bT4KLS0tCiBkb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5LXN0cnVjdHVyZS5hZG9jIHwg
MTMgKysrKysrKysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDMgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9tYW51YWwvY3VzdG9taXplLWRpcmVjdG9yeS1z
dHJ1Y3R1cmUuYWRvYyBiL2RvY3MvbWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJl
LmFkb2MKaW5kZXggNzlkZjYwY2RmYWFiLi41NThlM2EzYmU2NWIgMTAwNjQ0Ci0tLSBhL2RvY3Mv
bWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MKKysrIGIvZG9jcy9tYW51
YWwvY3VzdG9taXplLWRpcmVjdG9yeS1zdHJ1Y3R1cmUuYWRvYwpAQCAtMTMyLDYgKzEzMiw4IEBA
IHRoZSBvdXRwdXQgZGlyZWN0b3JpZXMgaW4gYSBzdHJ1Y3R1cmUgdW5kZXIgK291dHB1dC8rLgog
LS0tLQogIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMAogCisuREVGQVVMVF9HT0FM
IDo9IG15X3RhcmdldAorCiBUSElTX0VYVEVSTkFMX1BBVEggOj0gJChhYnNwYXRoICQoZGlyICQo
bGFzdHdvcmQgJChNQUtFRklMRV9MSVNUKSkpKQogCiAjIFB1dCBkb3dubG9hZHMgaW4gdGhpcyBk
aXJlY3RvcnkgaW5zdGVhZCBvZiBpbiB0aGUgQnVpbGRyb290IGRpcmVjdG9yeQpAQCAtMTQwLDEw
ICsxNDIsMTUgQEAgQlIyX0RMX0RJUiA9ICQoVEhJU19FWFRFUk5BTF9QQVRIKS9kbAogZW5kaWYK
IAogT1VUUFVUX0JBU0VESVIgPSAkKFRISVNfRVhURVJOQUxfUEFUSCkvb3V0cHV0Ci1PVVRQVVRf
RElSID0gJChPVVRQVVRfQkFTRURJUikvJChwYXRzdWJzdCAlX2RlZmNvbmZpZywlLCRAKQogCiBN
QUtFX0JVSUxEUk9PVCA9IEJSMl9ETF9ESVI9JChCUjJfRExfRElSKSAkKE1BS0UpIC1DICQoVEhJ
U19FWFRFUk5BTF9QQVRIKS9idWlsZHJvb3QgQlIyX0VYVEVSTkFMPSQoVEhJU19FWFRFUk5BTF9Q
QVRIKQogCi0lOiAkKFRISVNfRVhURVJOQUxfUEFUSCkvY29uZmlncy8lCi0JJChNQUtFX0JVSUxE
Uk9PVCkgTz0kKE9VVFBVVF9ESVIpICRACiskKE9VVFBVVF9CQVNFRElSKS8lOiAkKFRISVNfRVhU
RVJOQUxfUEFUSCkvY29uZmlncy8lX2RlZmNvbmZpZworCSQoTUFLRV9CVUlMRFJPT1QpIE89JEAg
JChub3RkaXIgJDwpCisKKyU6ICQoT1VUUFVUX0JBU0VESVIpLyUKKwkkKE1BS0VfQlVJTERST09U
KSBPPSQ8CisKK2NsZWFuOgorCXJtIC1yZiAkKE9VVFBVVF9CQVNFRElSKQogLS0tLQoKLS0gCjIu
NTYuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVp
bGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3Rz
LmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
