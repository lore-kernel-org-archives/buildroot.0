Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD606606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e7tPt8mt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QXfiub2P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D73541104;
	Sat, 19 Dec 2026 10:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HNCDIJi6W8V5; Sat, 19 Dec 2026 10:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84D0741209
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675998;
	b=Sa+HBny5st5EVWIc8E2Veh0fu6lzfWhSUsRDKegb85XNqWtB56/G6g5Gww/FpY1SNJdU
	 NoJvSl1zWGZ0YxnOEXmHpPzQCQpfYA/gCMRPL8GcD5WCg8EI11EdWGYAt5lMgUf3tFapa
	 /bv5c8DyDxXGyTdTui7ZMQUjrT2kk1QFfkkJ+kp+80fOZT6pDWUFviisEA4Iu1gcrGNfk
	 LdWhLQJcLl1MGfVL02Eqp1QSLZogWf5wa9a4xk1Zza8no/McEzECQRhPF1kKBM9yE0IzQ
	 y1jYQte7h/vcdPZn5h5GaObuV6FFJf3QrOxLuiW1IAGxA9LGaVuiot46jIDZCj67vFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=J32tKcnaZe4Uwo5XTO/evw1iDf59t6Mcn6N5aL5x9gI=;
	b=ecUsNUQUCyqUHSiFzhLcGVfaT8wXA0f291l5DdcJXjXVxrTRTbLW1mL/39gTNGVruVSn
	 U4Ak00RkkOMgKz/N1+nmJEMcGv9qZFoVWc1Mn34/kkVCAWnCu7vGaaqd8oWVwJZGKAh4J
	 LSfPDGHfE7cDq2F+0YSGkxNEZ5sHI8EXz/RwkCYuhrkK+g3H0KUJielcOwq0N+xQ7n3nn
	 nlktnQBlIuHY3BrMvTqVyP4KEuC5eQyjG/rVWte0SZLtV5fK5zLxIVArfj3MSI93gnNCC
	 uArbswPOkRexsUiRlQ5DGYqMnIdN4Ykig0kKoYRwothwIMnuHqbBaaeagidlJKo1Nag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675998;
	bh=J32tKcnaZe4Uwo5XTO/evw1iDf59t6Mcn6N5aL5x9gI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e7tPt8mtVw/o5xvsSjMhb3k+iCsMwvKtOD84vVQrJnkhLH5N357WPYumvzYy6bNxz
	 5O18Wb9Qx3t/9ZrRuT4gbmzzn0BdN7ndTXf9S7c8PkZmMBOpbBfALtOcd74HDww6Es
	 s/AfgucFNwcbVj1BhuwR4LEv+KD81zWUg1nsHgeYP/HoiIUHoW7yjyUTUj4O9b1enP
	 FACQZGM7QLVw2jjfJ79PJSpi93u4A+qoENI5mRcUiJmyHwTQwW8vvYL4BlOh3JFQr6
	 CQweGOlgH/EiATMbG4/mmTwAes9CPn3Rxqq96xMcVQeOV7c1vChiPzky8U763ghCVl
	 aataMBY9J5tVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84D0741209;
	Sat, 19 Dec 2026 10:26:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A8EC8E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8F7FA6066B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jhH0ghjbCgQ for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E7536065D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QXfiub2P
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7E7536065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:36 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ere7xsfDwW4Wdere8xMs1P; Sat, 19 Dec 2026 11:26:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675996; bh=A+3fOfQ1313CX1uPgTKiMM+u/wUQNFJ/FSRhqQriIdY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QXfiub2PgHSRTan1do5A/MayQjrEoJYmjSR/eztowd+XS/C0EyJP6znxIdNjwXNbK
 xh1YrxOY3FePXn7QeMX8ehRd8L5qySStaumvCaY9CQG8KcA5cIQqPUhjaK/TJY/YiN
 fHrxlyvZ1Di8at8Q+baveZTdMoexxpv1LAhzXx42t+Xz7YsdP4AYQk4bPyc3+RH73N
 JRa7RHt+muV33qanHjsLxiBraUhoWb0hSNnPgPfVm7c0XI0FZow/y+W+etQYMIBrEF
 HhqU94/IAwy1T6BuBf9yhjW19Lhk+0OxXLSPudrsGIPx4gttqqHiX6PSkdZNzEfA1b
 ijljX6Gl4xTBw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Mattias =?utf-8?q?Walstr=C3=B6m?= <lazzer@gmail.com>
Cc: buildroot@buildroot.org,
	Vadim Kochan <vadim4j@gmail.com>
Date: Sat, 19 Dec 2026 11:26:35 +0100
Message-ID: <20261219102635.365847-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260207153453.113393-1-lazzer@gmail.com>
References: <20260207153453.113393-1-lazzer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLrRxLbZ/aoxODleHIHojHnMjW9cPm7AZyND5eqsdu4dU2BXsMOQsK/ZzJ8MRz0e10nlsDT72ASPLHcIN+z0dNpHA0ZIeLJWgo39DIxNiVwucyOH4FRE
 J6X25nBhBUiWoyvFBLUw5Q1J7YclXxM1+IHxiItpolTCroFx7IUQqQvVhRkRTTwo5d6mM/hHcc5o1nsMHzwWUnCSFnU4uFS5La4yAuenbD+8PQuogpsahi8Q
 rjqfvP5es60ObtTyKZLT4PRIkiM24t1cdk3LSxQ7kBI=
Subject: Re: [Buildroot] [PATCH 1/1] package/frr: add configuration option
 to enable gRPC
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF0dGlhcywNCg0KT24gMDcvMDIvMjAyNiwgTWF0dGlhcyBXYWxzdHLDtm0gd3JvdGU6DQo+
IEFkZCBhIGNvbmZpZ3VyYXRpb24gb3B0aW9uIHRvIGNvbmZpZ3VyZSBtZ210ZCB1c2luZyBnUlBD
LiBUaGlzIGlzDQo+IHN0aWxsIGV4cGVyaW1lbnRhbCBhbmQgZmFyIGZyb20gYWxsIHRoaW5ncyBh
cmUgY29uZmlndXJhYmxlIHVzaW5nDQo+IGdSUEMgeWV0LCBidXQgc3RpbGwgdXNlZnVsIGluIHNv
bWUgdXNlLWNhc2VzLg0KDQp0aGUgcGF0Y2ggc3RpbGwgYXBwbGllcyBvbiBjdXJyZW50IG1hc3Rl
ciAoN2Y2ZjY2ODBlZSwgZnJyIDEwLjcuMSwNCmdycGMgMS44NC4xLCBsaWJhYnNlaWwtY3BwIDIw
MjYwODE3LjApLCBidXQgaXQgZG9lcyBub3QgYnVpbGQgdGhlcmUuDQpXaXRoIGJvb3RsaW4tYXJt
djctZ2xpYmMsIEJSMl9QQUNLQUdFX0ZSUj15LCBCUjJfUEFDS0FHRV9GUlJfR1JQQz15Og0KDQog
IC4uLi9zeXNyb290L3Vzci9pbmNsdWRlL2Fic2wvY29udGFpbmVyL2ludGVybmFsL3Jhd19oYXNo
X3NldC5oOjYyODo1OiBlcnJvcjogJ3hyZWZfcF8yMzQnIGRlZmluZWQgJ3N0YXRpYycgaW4gJ2Nv
bnN0ZXhwcicgZnVuY3Rpb24gb25seSBhdmFpbGFibGUgd2l0aCAnLXN0ZD1jKysyMycgb3IgJy1z
dGQ9Z251KysyMycNCiAgLi4uL3N5c3Jvb3QvdXNyL2luY2x1ZGUvYWJzbC9zdGF0dXMvc3RhdHVz
Lmg6MTA5ODozOiBlcnJvcjogdmFyaWFibGUgJ3hyZWZfcF80MTgnIG9mIG5vbi1saXRlcmFsIHR5
cGUgJ2NvbnN0IF94cmVmX3AnIGluICdjb25zdGV4cHInIGZ1bmN0aW9uIG9ubHkgYXZhaWxhYmxl
IHdpdGggJy1zdGQ9YysrMjMnIG9yICctc3RkPWdudSsrMjMnDQogIG1ha2VbMl06ICoqKiBbTWFr
ZWZpbGU6MTU5MDU6IGdycGMvbGliZnJyZ3JwY19wYl9sYS1mcnItbm9ydGhib3VuZC5wYi5sb10g
RXJyb3IgMQ0KICBtYWtlWzJdOiAqKiogW01ha2VmaWxlOjE1OTEyOiBncnBjL2xpYmZycmdycGNf
cGJfbGEtZnJyLW5vcnRoYm91bmQuZ3JwYy5wYi5sb10gRXJyb3IgMQ0KDQpJdCBsb29rcyBsaWtl
IEZSUidzIG93biBhc3NlcnQoKSBvdmVycmlkZSAodGhlIHhyZWYgb25lKSBnZXRzIGV4cGFuZGVk
DQppbnNpZGUgYWJzZWlsJ3MgY29uc3RleHByIGZ1bmN0aW9ucy4gSXQgcHJvYmFibHkgYnVpbHQg
YXQgdGhlIHRpbWUgeW91DQpzZW50IGl0LCB3aXRoIHRoZSBvbGRlciBhYnNlaWwvZ3JwYywgYnV0
IG5vdyBpdCBuZWVkcyBhbiB1cHN0cmVhbSBmaXgNCm9yIGEgcGF0Y2gsIHBsZWFzZSBjaGVjayBp
ZiB1cHN0cmVhbSBhbHJlYWR5IGhhcyBvbmUuDQoNCj4gK2NvbmZpZyBCUjJfUEFDS0FHRV9GUlJf
R1JQQw0KPiArCWJvb2wgImdSUEMgc3VwcG9ydCINCj4gKwlkZXBlbmRzIG9uIEJSMl9JTlNUQUxM
X0xJQlNURENQUCAjIGdycGMNCj4gKwlkZXBlbmRzIG9uIEJSMl9QQUNLQUdFX1BST1RPQlVGX0FS
Q0hfU1VQUE9SVFMgIyBncnBjDQo+ICsJZGVwZW5kcyBvbiBCUjJfVE9PTENIQUlOX0dDQ19BVF9M
RUFTVF84ICMgZ3JwYw0KPiArCWRlcGVuZHMgb24gQlIyX1BBQ0tBR0VfTElCQUJTRUlMX0NQUF9B
UkNIX1NVUFBPUlRTICMgZ3JwYw0KPiArCXNlbGVjdCBCUjJfUEFDS0FHRV9GUlJfUFJPVE9CVUYN
Cj4gKwlzZWxlY3QgQlIyX1BBQ0tBR0VfR1JQQw0KDQpUaGUgZGVwZW5kZW5jaWVzIG9mIGdycGMg
YXJlIG5vdCBhbGwgcHJvcGFnYXRlZCwgc28geW91IGNhbiBlbmQgdXANCndpdGggInVubWV0IGRp
cmVjdCBkZXBlbmRlbmNpZXMiIGZvciBCUjJfUEFDS0FHRV9HUlBDLiBDdXJyZW50bHkNCnBhY2th
Z2UvZ3JwYy9Db25maWcuaW4gaGFzOg0KDQoJZGVwZW5kcyBvbiBCUjJfSU5TVEFMTF9MSUJTVERD
UFANCglkZXBlbmRzIG9uIEJSMl9UT09MQ0hBSU5fSEFTX1RIUkVBRFMgIyBwcm90b2J1ZiwgcmUy
DQoJZGVwZW5kcyBvbiBCUjJfUEFDS0FHRV9QUk9UT0JVRl9BUkNIX1NVUFBPUlRTICMgcHJvdG9i
dWYNCglkZXBlbmRzIG9uIEJSMl9UT09MQ0hBSU5fR0NDX0FUX0xFQVNUXzEwICMgbGliYWJzZWls
LWNwcCwgcmUyDQoJZGVwZW5kcyBvbiAhQlIyX1NUQVRJQ19MSUJTICMgcHJvdG9idWYsIGxpYmFi
c2VpbC1jcHAsIHJlMg0KCWRlcGVuZHMgb24gQlIyX1RPT0xDSEFJTl9IQVNfU1lOQ180IHx8IEJS
Ml9UT09MQ0hBSU5fSEFTX0FUT01JQw0KCWRlcGVuZHMgb24gQlIyX1BBQ0tBR0VfTElCQUJTRUlM
X0NQUF9BUkNIX1NVUFBPUlRTDQoJZGVwZW5kcyBvbiBCUjJfVVNFX1dDSEFSICMgbGliYWJzZWls
LWNwcA0KDQp0aHJlYWRzLCAhc3RhdGljIGFuZCBTWU5DXzQgYXJlIGFscmVhZHkgY292ZXJlZCBi
eSBCUjJfUEFDS0FHRV9GUlINCml0c2VsZiwgYnV0IHlvdSBuZWVkIGdjYyA+PSAxMCBpbnN0ZWFk
IG9mIGdjYyA+PSA4IGFuZCBCUjJfVVNFX1dDSEFSLg0KDQpJbiB0aGUgc2FtZSB3YXkgQlIyX1BB
Q0tBR0VfRlJSX1BST1RPQlVGLCB0aGF0IHlvdSBzZWxlY3QsIGhhczoNCg0KCWRlcGVuZHMgb24g
QlIyX1BBQ0tBR0VfSE9TVF9QUk9UT0JVRl9BUkNIX1NVUFBPUlRTICMgcHJvdG9idWYtYw0KCWRl
cGVuZHMgb24gQlIyX0hPU1RfR0NDX0FUX0xFQVNUXzcgIyBwcm90b2J1Zi1jDQoNCmFuZCB0aG9z
ZSBtdXN0IGJlIHByb3BhZ2F0ZWQgdG8gQlIyX1BBQ0tBR0VfRlJSX0dSUEMgdG9vLiBCeSB0aGUg
d2F5LA0KaXMgLS1lbmFibGUtcHJvdG9idWYgKHByb3RvYnVmLWMsIEZQTS9NTEFHKSByZWFsbHkg
cmVxdWlyZWQgZm9yDQotLWVuYWJsZS1ncnBjPyBJZiBpdCdzIG5vdCwgcGxlYXNlIGRyb3AgdGhh
dCBzZWxlY3QuDQoNCj4gK2NvbW1lbnQgImdycGMgc3VwcG9ydCBmb3IgZnJyIG5lZWRzIGEgdG9v
bGNoYWluIHcvIEMrKywgZ2NjID49IDgiDQo+ICsJZGVwZW5kcyBvbiBCUjJfUEFDS0FHRV9QUk9U
T0JVRl9BUkNIX1NVUFBPUlRTDQo+ICsJZGVwZW5kcyBvbiBCUjJfUEFDS0FHRV9MSUJBQlNFSUxf
Q1BQX0FSQ0hfU1VQUE9SVFMNCj4gKwlkZXBlbmRzIG9uICFCUjJfSU5TVEFMTF9MSUJTVERDUFAg
fHwgIUJSMl9UT09MQ0hBSU5fR0NDX0FUX0xFQVNUXzgNCg0KVG8gYmUgdXBkYXRlZCBhY2NvcmRp
bmdseSAod2NoYXIsIGdjYyA+PSAxMCwgaG9zdCBnY2MgPj0gNykuIFRoaXMNCmNvbW1lbnQgYWxz
byBlbmRzIHVwIG91dHNpZGUgb2YgdGhlICJpZiBCUjJfUEFDS0FHRV9GUlIiIGJsb2NrLCBzbyBp
dA0KaXMgc2hvd24gZXZlbiB3aGVuIGZyciBpcyBub3QgZW5hYmxlZCAodGhlIGV4aXN0aW5nIHBy
b3RvYnVmIGNvbW1lbnQNCmhhcyB0aGUgc2FtZSBwcm9ibGVtKTogcGxlYXNlIGFkZCAiZGVwZW5k
cyBvbiBCUjJfUEFDS0FHRV9GUlIiLg0KDQo+ICsjIE9wdGlvbmFsIGdSUEMgc3VwcG9ydA0KPiAr
aWZlcSAoJChCUjJfUEFDS0FHRV9GUlJfR1JQQykseSkNCj4gK0ZSUl9ERVBFTkRFTkNJRVMgKz0g
Z3JwYyBob3N0LWdycGMNCg0KVGhlIGNvbW1lbnQgaXMgbm90IG5lZWRlZC4gVGhlIC5tayBwYXJ0
IGxvb2tzIGZpbmUgdG8gbWUgb3RoZXJ3aXNlLg0KDQpQbGVhc2Ugc2VuZCBhIHYyIGJ1aWxkIHRl
c3RlZCB3aXRoIHV0aWxzL3Rlc3QtcGtnIHVuZGVyIHV0aWxzL2RvY2tlci1ydW4gb24gY3VycmVu
dCBtYXN0ZXIuDQoNCkJlc3QgcmVnYXJkcw0KR2l1bGlvDQpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9v
dEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2J1aWxkcm9vdAo=
