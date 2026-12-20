Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776A4606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 22:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L1wq5BQI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dKvH4Zhs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 484D180C8E;
	Sun, 20 Dec 2026 22:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7yfGntSF5Qn; Sun, 20 Dec 2026 22:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD43180C97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797805730;
	b=We93kdwdwoA+j9rdqB3lxU4N0ztGYUyFVJHQAGWZMiSnS6H9QDMcREApYswJnfVBzKur
	 qNdmiDcAxJGBlLie4FZeicWKrBafCH/5p/L4iX2cQ89Rr1PlpMKwIxt4NjeJjA3lT7xNx
	 D282YDrOUCh9BlGLdplBWou+TUj63kRrNBMP9/3oMq/JxoxyUneM7XlJcaNG1DgF/zf8I
	 qaCOqs00NZ9YlwEd3H9p3k7Y1re9JsO6F3UvUWF69AlmL82fsY+KE9pLa4cOu02HAkdde
	 ZeBUhRMAbGgPZe7rYBXOjJtogKKmV60kTc0CUq7nlh123Lz7EdwgFZ6La9EqZHCPD4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797805730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0fLzzjpSii0rxDRsDoj53lBDLO5Kjzt8lXka1AC31aE=;
	b=R0hggRjQTCvF6ve3ks5xHuMo8OAwWz0zT8Yt6BYkMhJLLFkYsbXdEJIpkyslFdIuGiIp
	 8GV7gKKKZQx0FPkACq5NbwystJST6dFqWQlSZE33CDyRAJQYMxJ+ctm8D9ZrAzqhBIhru
	 1c/tMkVQ9bwTU6mLCe62ceEgtElYvWKy9aQPRDPwwiDRHvE24JZy133yeRh9PAI2iQAF9
	 3UQ3UL42hrzfsTiL3wrD1RVUlJB/fAJkhOfS3wac3HONbLAeV/2eiPoRag5tFK0JrtRpY
	 AFVqHYauhtF48djsAyNFetf+qcnVX3yUxVG931RVURcxAhm5lxlAk7h+ULW/biLCnnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797805730;
	bh=0fLzzjpSii0rxDRsDoj53lBDLO5Kjzt8lXka1AC31aE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=L1wq5BQIlkU4CEceWYxPtZrVPRNjNNAZmWxsB8zOyTcWZ0uMw1MwJ/4e6Wl0gBIHS
	 pHQQLFxGBsDk+ivma4Rp7P/bVvwdb17O1iw0PVDzgvJ/fd/G6dLjcHscsi1Tm++Zrp
	 ogAjvoMnutRRSYKSlB3E3eEZ/jwGzIB9I1g4F98fyPNGsf3XMwYODn4oRRIn/tNqsp
	 TikEReLy/3EJyUAN3uf755gy3Ih+JYn+YNpkZQxkJPefi0cV1als25H8XabL5dXlxY
	 m9ZzmQEd2eII7nsdK6GINUPprHjPQ6x5UflXooEJSws5PhmYvYAAWaTRLzA62Hs/9Y
	 JxCjVLiyt2GFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD43180C97;
	Sun, 20 Dec 2026 22:28:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 160B8DA6
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 22:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1378C40076
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 22:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DyQjqz_2Bwcq for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 22:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E45224006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dKvH4Zhs
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E45224006F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 22:28:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fPOUxhVlc1OaIfPOUxubsS; Sun, 20 Dec 2026 23:28:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797805723; bh=+BqIVcYCyLdMaqXFqmoeAo3SMxdSR0Y8ekj3H0IRuPw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dKvH4ZhseX3ZZXGz5wGF9OekckcqOuEhH80U1360+CJcUVEvOMs6ywdc0VTn9omeh
 UEMc/mR/6dzP3jNvfbWBt4yc2xLQCAv9y6nLugogKSyBwMK2EzNHEiRmUbCbf5oQX/
 dM23qtYHoOcRw4zy8kecaqW4EjnBIU4fh1QgygKKyy4Mc28GllZmQFUB9CgfO1+i3C
 CxJcKqceSMrhpGXZBIT8Bf50vDWhQa0oS7kqwKoxM9rjQTxGe5terqo4uVSlUwEsqU
 lGBp/UkgDlN79FPa6KQpdZcHYdp6st+GqNUEEHP8pxJ4HhGfEGubp5XrYzDb3jLZQz
 Ws00kp2e2vDmw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>,
 =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
Date: Sun, 20 Dec 2026 23:28:42 +0100
Message-ID: <20261220222842.3326082-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayZthsvmdwrUgzyn@waldemar-brodkorb.de>
References: <aY9Eu3230TANCBka@waldemar-brodkorb.de>
 <20261219102632.365778-1-giulio.benetti@benettiengineering.com>
 <ayZthsvmdwrUgzyn@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBZpZevWu7GcZT7c+5lOwzbDmU//07CxPaw6Dd+EFP/hpkz3AXkWrxPqOCxQsSgQKWL9kWf7T7zxFX6OUEs29LHfPxeI9tzjEBZwiZXH9BI+5zliBlQR
 sK8J0HP4AO8AM5jLYVk4Adf9PXKv5WLY2miw6ABdJkH+mRjwNfryh1VMI4wAlvfx6Ono/vxr0fXq1OHK8Benpt/S0+bka9MnTXp6p+ee37jkFdquxVFEgzb0
 cbFDsYf/Wl+V5LFy8xlJ1aON3dCJzYuuy5eV88/0ov6g6TgOxbogV5Cxg8dvUOmnIyuMhtWtGqr5qPjVer47BVRXOue0zZBiaqs4M8jTDdWu1C1fkHANEbuW
 jb6Ewntc
Subject: Re: [Buildroot] [PATCH] package/libfm: enable udisks support (for
 2025.02.x)
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgV2FsZGVtYXIsIEFsbCwNCg0KT24gMTkvMTIvMjAyNiwgV2FsZGVtYXIgQnJvZGtvcmIgd3Jv
dGU6DQo+IEkgZG9uJ3QgcmVtZW1iZXIgdGhlIGRldGFpbHMsIGJ1dCB5ZXMsIGl0IGlzIHdvcmtp
bmcgaW4gMjAyNS4wMi54DQo+IGZvciBtZS4gSXQgdXNlcyBndmZzZCBhdCBydW50aW1lLCB0b28u
IEkgaGFkIGEgaGFyZCB0aW1lIHRvIGdldCBpdA0KPiBydW5uaW5nLCBzbyBtYXliZSB0aGUgLS1l
bmFibGUtdWRpc2tzIGNvbmZpZ3VyZSBvcHRpb24gaXMNCj4gdW5uZWNlc3NhcnkuDQoNCml0IGlz
IGluZGVlZCB1bm5lY2Vzc2FyeTogd2hhdCBtYWtlcyBwY21hbmZtIHZvbHVtZSBtYW5hZ2VtZW50
IHdvcmsNCmlzIHlvdXIgb3RoZXIgcGF0Y2gsIDQ5ZDFlYTkzZjcgKCJwYWNrYWdlL2d2ZnM6IGVu
YWJsZSBvcHRpb25hbA0KdWRpc2tzIHN1cHBvcnQiKSwgbm90IGxpYmZtJ3MgdWRpc2tzIGJhY2tl
bmQuIEFuZCAyMDI1LjAyLnggYXMgaXQNCmlzIG5vdyBkb2Vzbid0IGhhdmUgdGhhdCBjb21taXQs
IHNvIHRoZXJlIGl0IGRvZXNuJ3Qgd29yay4NCg0KSSd2ZSBydW4gdGhlIHNhbWUgdGVzdCBvbiB0
aHJlZSB0cmVlcywgZWFjaCB0aW1lIHdpdGhvdXQgdGhpcw0KcGF0Y2gsIHNvIGxpYmZtIGJ1aWx0
IHdpdGggLS1kaXNhYmxlLXVkaXNrczogcWVtdSBhYXJjaDY0IHZpcnQsDQpleHRlcm5hbCBBcm0g
R05VIHRvb2xjaGFpbiAoZ2xpYmMsIGdjYyAxNC4yKSwgZXVkZXYsIExpbnV4IDYuMS40NCwNClh2
ZmIsIHBjbWFuZm0gd2l0aCBHVEszLCBhbmQ6DQoNCiAgQlIyX1BBQ0tBR0VfUENNQU5GTT15DQog
IEJSMl9QQUNLQUdFX0dWRlM9eQ0KICBCUjJfUEFDS0FHRV9VRElTS1M9eQ0KDQpwbHVzIGEgdmly
dGlvIGRpc2sgZm9ybWF0dGVkIGFzIGV4dDIgd2l0aCBsYWJlbCBCUlRFU1QuIEluIGEgRC1CdXMN
CnNlc3Npb24gKGRidXMtcnVuLXNlc3Npb24pIEkgcnVuIGdpbyBtb3VudCAtbGksIGdpbyBtb3Vu
dCAtZA0KL2Rldi92ZGEsIHRoZW4gc3RhcnQgcGNtYW5mbSBhbmQgdGFrZSBhIHNjcmVlbnNob3Qg
b2YgdGhlIFh2ZmINCmRpc3BsYXkuDQoNCm1hc3RlciAoOTVhODc2ZTFlNik6DQoNCiAgIyBnaW8g
bW91bnQgLWxpDQogIERyaXZlKDApOiBWaXJ0SU8gRGlzaw0KICAgIFR5cGU6IEdQcm94eURyaXZl
IChHUHJveHlWb2x1bWVNb25pdG9yVURpc2tzMikNCiAgICBWb2x1bWUoMCk6IEJSVEVTVA0KICAg
ICAgVHlwZTogR1Byb3h5Vm9sdW1lIChHUHJveHlWb2x1bWVNb25pdG9yVURpc2tzMikNCiAgIyBn
aW8gbW91bnQgLWQgL2Rldi92ZGENCiAgIyBtb3VudCB8IGdyZXAgdmRhDQogIC9kZXYvdmRhIG9u
IC9ydW4vbWVkaWEvcm9vdC9CUlRFU1QgdHlwZSBleHQyIChydyxub3N1aWQsbm9kZXYscmVsYXRp
bWUsZXJyb3JzPXJlbW91bnQtcm8pDQoNCmFuZCBwY21hbmZtIGxpc3RzIEJSVEVTVCBpbiBpdHMg
UGxhY2VzIHNpZGUgcGFuZS4gZ3Zmc2QsDQpndmZzLXVkaXNrczItdm9sdW1lLW1vbml0b3IgYW5k
IHVkaXNrc2QgYXJlIGFsbCBzdGFydGVkIGJ5IEQtQnVzDQphY3RpdmF0aW9uLg0KDQoyMDI1LjAy
LnggKDYyYzBmOTFkMmMpOg0KDQogICMgZ2lvIG1vdW50IC1kIC9kZXYvdmRhDQogIGdpbzogL2Rl
di92ZGE6IE5vIHZvbHVtZSBmb3IgZ2l2ZW4gSUQNCg0Kbm8gdm9sdW1lIGluIHBjbWFuZm0sIGFu
ZCBubyBndmZzLXVkaXNrczItdm9sdW1lLW1vbml0b3IgaW5zdGFsbGVkLA0Kc2luY2UgcGFja2Fn
ZS9ndmZzL2d2ZnMubWsgdGhlcmUgc3RpbGwgaGFzIC1EdWRpc2tzMj1mYWxzZS4NCg0KMjAyNS4w
Mi54ICsgNDlkMWVhOTNmNyBjaGVycnktcGlja2VkIChpdCBhcHBsaWVzIGNsZWFubHkpOiBzYW1l
DQpyZXN1bHQgYXMgbWFzdGVyLCBCUlRFU1QgaXMgbGlzdGVkIGJ5IGdpbyBhbmQgaW4gcGNtYW5m
bSwgYW5kIGl0DQpnZXRzIG1vdW50ZWQgYXQgL3J1bi9tZWRpYS9yb290L0JSVEVTVC4NCg0KU286
DQoNCiAtIHRoaXMgbGliZm0gcGF0Y2ggaXNuJ3QgbmVlZGVkIGFuZCBjYW4ndCB3b3JrIG9uIG1h
c3RlciBhbnl3YXk6DQogICAtLWVuYWJsZS11ZGlza3MgbmVlZHMgZGJ1cy1nbGliLCB3aGljaCBo
YXMgYmVlbiByZW1vdmVkDQogICAoMTY2MTI5OGJiZSksIGFuZCB0aGF0IGJhY2tlbmQgb25seSB0
YWxrcyB0byB0aGUgVURpc2tzIDEgRC1CdXMNCiAgIEFQSSwgd2hpY2ggdWRpc2tzMiBkb2Vzbid0
IHByb3ZpZGUuIENhbiB5b3UgcGxlYXNlIG1hcmsgaXQgYXMNCiAgIFJlamVjdGVkIGluIHBhdGNo
d29yaz8NCg0KIC0gVGhvbWFzLCBSYXBoYcOrbCwgVGl0b3VhbjogY291bGQgeW91IHBsZWFzZSBi
YWNrcG9ydCA0OWQxZWE5M2Y3DQogICAoInBhY2thZ2UvZ3ZmczogZW5hYmxlIG9wdGlvbmFsIHVk
aXNrcyBzdXBwb3J0IikgdG8gMjAyNS4wMi54Pw0KICAgV2l0aG91dCBpdCBwY21hbmZtL2d2ZnMg
Y2FuJ3Qgc2VlIHVkaXNrcyB2b2x1bWVzIHRoZXJlLg0KDQpTaWRlIG5vdGU6IG9uIDIwMjUuMDIu
eCB0aGUgZGVmYXVsdCBHVEsyIGJ1aWxkIG9mIHBjbWFuZm0gZG9lc24ndA0KYnVpbGQgd2l0aCB0
aGUgZXh0ZXJuYWwgQXJtIEdOVSB0b29sY2hhaW4gKGdjYyAxNC4yKSwgbGliZ3RrMiBmYWlscw0K
aW4gZ3RrY2VsbHJlbmRlcmVyc3Bpbi5jIHdpdGggYW4gaW5jb21wYXRpYmxlLXBvaW50ZXItdHlw
ZXMgZXJyb3IsDQpzbyBJJ3ZlIHRlc3RlZCB0aGUgR1RLMyBidWlsZCBvbmx5Lg0KDQpCZXN0IHJl
Z2FyZHMNCkdpdWxpbw0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRw
czovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
