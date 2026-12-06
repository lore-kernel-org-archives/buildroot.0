Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68865606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zm3YPza1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eg3KWfLS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43B8C4054D;
	Sun,  6 Dec 2026 17:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Hs0WC1KrlCl; Sun,  6 Dec 2026 17:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55A85405E9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577043;
	b=nLztNoLbh76kyATJAvySjsbQuzUoXZUzXwHBwijwwq5hJgt/O0sIKJQDK64oTPbCN49/
	 lewuoypnEtXtcbjVbt5rhnTkAICVz63ltRjztFCrWRuLpVHGx9NRkvJopuWcwNQ/EK//R
	 zFegpKd9/4az0VRvUgo8YA/SyfZQfS6nTWstREU2wyfCaNK2/451TipFjtShCXVrBDKHq
	 QICE12SnznyqrLDYp3JdmS+2joSyktyd28DNKpyd5dmjIuj+Bx0J3lt6oRCSgOAvmxOus
	 O9X/ewURTdcmNg1lLieUfcTQReq5xg5pHmm08rDxVBlgJ0BxJ5WZu5oc/0yqgFenEeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=STZF0BWTv4Fe05E0jdUR9HHOw9I7thXZL1kP84dK5Fo=;
	b=qxh9auEE9d1CTZnuRbFmpA49ko4s9SEvxytuyL2ZVoKmLR5HE03BMxSVqd0xJbGgdqVy
	 UJPygN1hAvZujLlyTsGZPf8dLB66FAzF14TFFi3ty02HAuENglWbNy6o4ZbwFRniY0qZX
	 kvGHEbks+gK9mgKX3G1YzXtnnMUqwQ7IGZWtD162z/supK8KPnGvsnvuXlHc/tftqCN2s
	 /O0ev1eWgRQk5QD6n0N3ECe+EBec1LWTgeFop18QvvHpawED2FSdfS4YR4BPEajDZJHLH
	 es6O5p+tDkxA7EPQeOKlxeoH1Li230tH/lfs8XwsndNsSKerfIYmH5wcjHeJpa6vg4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577043;
	bh=STZF0BWTv4Fe05E0jdUR9HHOw9I7thXZL1kP84dK5Fo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zm3YPza181/BQ069WBeR1+8mHSIBr9+t+evAKjnxEupoTHPO7dyA93Nu+2AiRyJeT
	 8xKuakPmHngKenvEuB7tDCcVnYRIWT8p7I3eIlnHSfGrQiw3vThkajqPQjfujeNhnW
	 vWACfpe21ZZ0X7lLzkqcGi75+bBn4mwhHOpzUP76+BIc3uXAhd0yUhHKOndaFM+GyA
	 ghTWiHaxzx3IDytE4iwQSznzAaRpIaRukwlFKgha+sgWN9xeNvd8dGD6iMHUrW5m2S
	 VzyJkRl0/tB0zBk1RSxLM9fTyAtbfIYYo7qYTpRup+5eJXCK8wODIJwpTCdWOWQg/X
	 5rktk7HtpCndQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55A85405E9;
	Sun,  6 Dec 2026 17:10:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 08D557AA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E36FC6069E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edjE8_B-Antb for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D73760673
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eg3KWfLS
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D73760673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:38 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkyx3lj7W41baFkyx6ppP; Sun, 06 Dec 2026 18:10:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577036; bh=c6fdfl3dmUSjLGUQ1f7e3uPrjnKYeDzr2o14DSh2VXw=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=eg3KWfLSkhQYsABivkjYNyc8lwyTK3HMi3v5miRn0Rum9dD7AyTfYHR08O7ZwphBf
 84u4So4w5Nv7/3stPaqNCq6KFVWc1qVjteiNgIQHIFFTAC/mq/vFEZfw1p2QRjRfvL
 tMMEKjy0BYClWOBrBXnShNLsWrMmJgBmzacxxkgr/NTuKRI1s/Qt4TJ/raIWMsSWFs
 PVC+1fpOR6PadXsEHSmXba5oQUfzQwlq2bAQ2633SrkFpKLrmXVVIJYSfE8iGeQ0AS
 LmsglQrbiC9QHR6kuKWszzKn+b+9O72j2Zns0JJJ97UJrlZtmVb91CdBCOftQDi05U
 VXy54miS9MPdQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:32 +0100
Message-ID: <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKb4vvq6OOOHXSBdnz3TDEX70owMfGOTCV6TFsx61fiW9x84XHN2ABDEt2MJZB6Szg4N/5D0/uEs09f2zB/+d0Yf0r8zcrod0EOQst4+nPDop9iz02hY
 5FROcZxkm/VxJQvInLXmM5670a9bnFLZ9oMpJRHIx7XzqMz1ykLMMr4tpv1Yg+a7jpoA1eNicBfBSFsOdme/XIKh4CljNen7cFoRnARxoN93lC/FY1zGLtJe
 oBQuUIocpkKBh01V5yW/WkgDhu2uKotpsOcMkzEE7JIpoL68iRy3EutMqy2Lc0FudVaMrLGfz3OkQkjyCE/+mqBOtCpbM0UlSNiZZuAbyrK2z08sFyJf7GkK
 EVsfVf+j5QvNlbYepx/AeoJ54QeYpf2ATW/Y4qHlzZuD/eaN+mc=
Subject: [Buildroot] [PATCH v6 05/11] package/lttng-libust: fix segmentation
 fault with musl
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxpc3RlbmVyIHRocmVhZHMgb2YgbGlibHR0bmctdXN0IG5lZWQgbW9yZSB0aGFuIDEyOCBr
QiBvZiBzdGFjaywKd2hpY2ggaXMgdGhlIGRlZmF1bHQgdGhyZWFkIHN0YWNrIHNpemUgb2YgbXVz
bCwgc28gYW55IGFwcGxpY2F0aW9uIHRoYXQKbG9hZHMgbGlibHR0bmctdXN0LnNvIGNyYXNoZXMg
d2l0aCBhIHNlZ21lbnRhdGlvbiBmYXVsdCBhdCBzdGFydHVwIHdpdGgKYSBtdXNsIHRvb2xjaGFp
bi4KClRoaXMgaGFwcGVucyB3aXRoIHRoZSAuTkVUIHJ1bnRpbWUgYnVpbHQgZnJvbSBzb3VyY2Us
IHRoYXQgbG9hZHMKbGliY29yZWNscnRyYWNlcHRwcm92aWRlci5zbywgd2hpY2ggaXMgbGlua2Vk
IGFnYWluc3QgbGlibHR0bmctdXN0LnNvLgoKQmFja3BvcnQgdGhlIHVwc3RyZWFtIGNvbW1pdCwg
bm90IHJlbGVhc2VkIHlldCwgdGhhdCByZXF1ZXN0cyBhdCBsZWFzdAo1MTIgS2lCIG9mIHN0YWNr
IGZvciB0aGVzZSB0aHJlYWRzLgoKQXNzaXN0ZWQtYnk6IENsYXVkZSBGYWJsZSA1LjIKU2lnbmVk
LW9mZi1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpK3Rla3ZveEBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgotLS0KQ2hhbmdlcyB2NSAtPiB2NjoKLSBuZXcgcGF0Y2gKLS0tCiAuLi5h
LW1pbmltdW0tbGlzdGVuZXItdGhyZWFkLXN0YWNrLXNpemUucGF0Y2ggfCA5MiArKysrKysrKysr
KysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOTIgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUg
MTAwNjQ0IHBhY2thZ2UvbHR0bmctbGlidXN0LzAwMDItRml4LWVuc3VyZS1hLW1pbmltdW0tbGlz
dGVuZXItdGhyZWFkLXN0YWNrLXNpemUucGF0Y2gKCmRpZmYgLS1naXQgYS9wYWNrYWdlL2x0dG5n
LWxpYnVzdC8wMDAyLUZpeC1lbnN1cmUtYS1taW5pbXVtLWxpc3RlbmVyLXRocmVhZC1zdGFjay1z
aXplLnBhdGNoIGIvcGFja2FnZS9sdHRuZy1saWJ1c3QvMDAwMi1GaXgtZW5zdXJlLWEtbWluaW11
bS1saXN0ZW5lci10aHJlYWQtc3RhY2stc2l6ZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NApp
bmRleCAwMDAwMDAwMDAwLi5lMTQxOTAzODYxCi0tLSAvZGV2L251bGwKKysrIGIvcGFja2FnZS9s
dHRuZy1saWJ1c3QvMDAwMi1GaXgtZW5zdXJlLWEtbWluaW11bS1saXN0ZW5lci10aHJlYWQtc3Rh
Y2stc2l6ZS5wYXRjaApAQCAtMCwwICsxLDkyIEBACitGcm9tIDI4ZjdlOWRlYjNjZjIwNzUwNWI5
MDk3ZTI1ZGY0YzVlZDJkMDQ3NDQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBPbGl2
aWVyIERpb24gPG9kaW9uQGVmZmljaW9zLmNvbT4KK0RhdGU6IFRodSwgNSBOb3YgMjAyNiAxMjow
OTowMiAtMDUwMAorU3ViamVjdDogW1BBVENIXSBGaXg6IGVuc3VyZSBhIG1pbmltdW0gbGlzdGVu
ZXIgdGhyZWFkIHN0YWNrIHNpemUKK01JTUUtVmVyc2lvbjogMS4wCitDb250ZW50LVR5cGU6IHRl
eHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKK0NvbnRlbnQtVHJhbnNmZXItRW5jb2Rpbmc6IDhiaXQK
KworT0JTRVJWRUQgSVNTVUUKK+KUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKU
geKUgQorCitBcHBsaWNhdGlvbnMgY29uZmlndXJlZCB3aXRoIHNtYWxsIGRlZmF1bHQgdGhyZWFk
IHN0YWNrcyBjYW4gZXhoYXVzdCBhbiBVU1QKK2xpc3RlbmVyIHRocmVhZCBzdGFjayB3aGlsZSBw
cm9jZXNzaW5nIGEgY29tbWFuZC4KKworQ0FVU0UKK+KUgeKUgeKUgeKUgeKUgQorCitUaGUgbGlz
dGVuZXIgdGhyZWFkIGFsbG9jYXRlcyBhIDEyOCBLaUIgcGF5bG9hZCBidWZmZXIgb24gaXRzIHN0
YWNrLiBUaGUKK2RlZmF1bHQgc3RhY2sgc2l6ZSBmb3IgYSBuZXcgcHRocmVhZCBjYW4gYmUgdG9v
IHNtYWxsIHRvIGhvbGQgdGhpcyBidWZmZXIsCit0aGUgbGlzdGVuZXIgY2FsbCBjaGFpbiwgYW5k
IGxpYmMgb3IgcHRocmVhZCBzdGFjayB1c2FnZS4KKworU09MVVRJT04KK+KUgeKUgeKUgeKUgeKU
geKUgeKUgeKUgQorCitRdWVyeSB0aGUgc3RhY2sgc2l6ZSBpbiB0aGUgc2hhcmVkIHB0aHJlYWQg
YXR0cmlidXRlcyB1c2VkIGZvciBVU1QgbGlzdGVuZXIKK3RocmVhZHMgd2l0aCBwdGhyZWFkX2F0
dHJfZ2V0c3RhY2tzaXplKCkuIElmIGl0IGlzIGJlbG93IDUxMiBLaUIsIHJhaXNlIGl0Cit0byA1
MTIgS2lCIHdpdGggcHRocmVhZF9hdHRyX3NldHN0YWNrc2l6ZSgpLiBQcmVzZXJ2ZSBkZWZhdWx0
IHN0YWNrIHNpemVzCit0aGF0IGFscmVhZHkgbWVldCBvciBleGNlZWQgdGhpcyBtaW5pbXVtLgor
CitLTk9XTiBEUkFXQkFDS1MKK+KUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKUgeKU
geKUgeKUgQorCitBcHBsaWNhdGlvbnMgd2l0aCBhIGRlZmF1bHQgdGhyZWFkIHN0YWNrIHNpemUg
YmVsb3cgNTEyIEtpQiByZXNlcnZlIG1vcmUKK3N0YWNrIG1lbW9yeSBmb3IgZWFjaCBsaXN0ZW5l
ciB0aHJlYWQuCisKK0NoYW5nZS1JZDogSTRkNTI1NWYyMzQ5Njg1ZmFiNTgzZGZiOGVkM2Y0Y2Fi
Yzc3MDgyYzUKK1NpZ25lZC1vZmYtYnk6IE9saXZpZXIgRGlvbiA8b2Rpb25AZWZmaWNpb3MuY29t
PgorU2lnbmVkLW9mZi1ieTogTWF0aGlldSBEZXNub3llcnMgPG1hdGhpZXUuZGVzbm95ZXJzQGVm
ZmljaW9zLmNvbT4KK1Vwc3RyZWFtOiBodHRwczovL2dpdGh1Yi5jb20vbHR0bmcvbHR0bmctdXN0
L2NvbW1pdC8yOGY3ZTlkZWIzY2YyMDc1MDViOTA5N2UyNWRmNGM1ZWQyZDA0NzQ0CitTaWduZWQt
b2ZmLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGkrdGVrdm94QGJlbmV0dGllbmdp
bmVlcmluZy5jb20+CistLS0KKyBzcmMvbGliL2x0dG5nLXVzdC9sdHRuZy11c3QtY29tbS5jIHwg
MjAgKysrKysrKysrKysrKysrKysrKysKKyAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygr
KQorCitkaWZmIC0tZ2l0IGEvc3JjL2xpYi9sdHRuZy11c3QvbHR0bmctdXN0LWNvbW0uYyBiL3Ny
Yy9saWIvbHR0bmctdXN0L2x0dG5nLXVzdC1jb21tLmMKK2luZGV4IDA0NzBjZWU5Li44MjkxMTNm
MSAxMDA2NDQKKy0tLSBhL3NyYy9saWIvbHR0bmctdXN0L2x0dG5nLXVzdC1jb21tLmMKKysrKyBi
L3NyYy9saWIvbHR0bmctdXN0L2x0dG5nLXVzdC1jb21tLmMKK0BAIC04Myw2ICs4MywxNSBAQAor
ICAqLworIHN0YXRpYyBpbnQgaW5pdGlhbGl6ZWQ7CisgCisrLyoKKysgKiBUaGUgbGlzdGVuZXIg
dGhyZWFkIGFsbG9jYXRlcyBhIExUVE5HX1VTVF9DT01NX01BWF9QQVlMT0FEX1NJWkUgKDEyOCBL
aUIpCisrICogcGF5bG9hZCBidWZmZXIgb24gaXRzIHN0YWNrLiBFbnN1cmUgYSBtaW5pbXVtIHN0
YWNrIHNpemUgb2YgNTEyIEtpQiB0byBsZWF2ZQorKyAqIHJvb20gZm9yIHRoZSBidWZmZXIsIHRo
ZSBsaXN0ZW5lciBjYWxsIGNoYWluLCBhbmQgbGliYy9wdGhyZWFkIHN0YWNrIHVzYWdlCisrICog
ZXZlbiB3aGVuIHRoZSBhcHBsaWNhdGlvbiBjb25maWd1cmVzIGEgc21hbGxlciBkZWZhdWx0IHN0
YWNrIHNpemUuIFByZXNlcnZlCisrICogbGFyZ2VyIGRlZmF1bHQgc3RhY2sgc2l6ZXMuCisrICov
CisrI2RlZmluZSBMVFROR19VU1RfTElTVEVORVJfTUlOX1NUQUNLX1NJWkUgKDUxMiAqIDEwMjQp
CisrCisgLyoKKyAgKiBUaGUgdXN0X2xvY2svdXN0X3VubG9jayBsb2NrIGlzIHVzZWQgYXMgYSBj
b21tdW5pY2F0aW9uIHRocmVhZCBtdXRleC4KKyAgKiBIZWxkIHdoZW4gaGFuZGxpbmcgYSBjb21t
YW5kLCBhbHNvIGhlbGQgYnkgZm9yaygpIHRvIGRlYWwgd2l0aAorQEAgLTI1MTcsNiArMjUyNiw3
IEBAIHZvaWQgbHR0bmdfdXN0X2N0b3Iodm9pZCkKKyAJc3RydWN0IHRpbWVzcGVjIGNvbnN0cnVj
dG9yX3RpbWVvdXQ7CisgCXNpZ3NldF90IHNpZ19hbGxfYmxvY2tlZCwgb3JpZ19wYXJlbnRfbWFz
azsKKyAJcHRocmVhZF9hdHRyX3QgdGhyZWFkX2F0dHI7CisrCXNpemVfdCBzdGFja19zaXplOwor
IAlpbnQgdGltZW91dF9tb2RlOworIAlpbnQgcmV0OworIAl2b2lkICpoYW5kbGU7CitAQCAtMjYz
OCw2ICsyNjQ4LDE2IEBAIHZvaWQgbHR0bmdfdXN0X2N0b3Iodm9pZCkKKyAJaWYgKHJldCkgewor
IAkJRVJSKCJwdGhyZWFkX2F0dHJfc2V0ZGV0YWNoc3RhdGU6ICVzIiwgc3RyZXJyb3IocmV0KSk7
CisgCX0KKysJcmV0ID0gcHRocmVhZF9hdHRyX2dldHN0YWNrc2l6ZSgmdGhyZWFkX2F0dHIsICZz
dGFja19zaXplKTsKKysJaWYgKHJldCkgeworKwkJRVJSKCJwdGhyZWFkX2F0dHJfZ2V0c3RhY2tz
aXplOiAlcyIsIHN0cmVycm9yKHJldCkpOworKwl9IGVsc2UgaWYgKHN0YWNrX3NpemUgPCBMVFRO
R19VU1RfTElTVEVORVJfTUlOX1NUQUNLX1NJWkUpIHsKKysJCXJldCA9IHB0aHJlYWRfYXR0cl9z
ZXRzdGFja3NpemUoJnRocmVhZF9hdHRyLAorKwkJCQlMVFROR19VU1RfTElTVEVORVJfTUlOX1NU
QUNLX1NJWkUpOworKwkJaWYgKHJldCkgeworKwkJCUVSUigicHRocmVhZF9hdHRyX3NldHN0YWNr
c2l6ZTogJXMiLCBzdHJlcnJvcihyZXQpKTsKKysJCX0KKysJfQorIAorIAlpZiAodXN0X2FwcC5h
bGxvd2VkKSB7CisgCQlwdGhyZWFkX211dGV4X2xvY2soJnVzdF9leGl0X211dGV4KTsKKy0tIAor
Mi40Ny4zCisKLS0gCjIuNDcuMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
