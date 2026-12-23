Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E17606A338
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cud/Lfe7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gF1vY9PW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B24A740B2E;
	Wed, 23 Dec 2026 14:11:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LlZ_AVlqJLNq; Wed, 23 Dec 2026 14:11:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC7BF40B26
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035078;
	b=GGh0ak7JyAEwUb0yyirz0XgHEptRuurxsksztdLo4XaN/Kx4WBiCYI8/Vv1XxGSDvg+q
	 PT+JzhP0WfZUJBMil22pG6JcdSt2/NKSRJrXug5P1DKc4kBgZLc2fjatjvk2slTKGU0H+
	 2byEqkJYnHdvOt4LHSPH8SILduWRgJAtxc0c70eP+DjXfIxiJToie2HNtPabNVdTXfBhX
	 CV/+64C+SSz7b2qONH9VWOow9FZE/iNnDs6WHgtB20joBfsEuXiAchdjMHcPeoyeDQKlc
	 KDk9ZbuJhVez9BFXgKwUvNZjHqUZfuT/dmud9PFfN7hhJgKJgkDBcDGN1pK5Pl2EH9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2y1Zbw2iDEMog662/9+MIpiq5wYgw8Ez7DuQ+PqBbFY=;
	b=Cq14M5PlBgTg1iOjpCX9h3Idm35Zh5JEbcFuQ+HGfFbxrnw6E+rABACYaDv+qRsrrE4b
	 sgsjYSodTbNU6HCset82u+QnQFQ5wEolDnvTLSmNQxAX1Kt+vPC3ycd/VRWtbwi7iSE59
	 EhMecsMP8o/zEWZJkprnmqGvcRRP/cc1bi7k18mLi4yO85fySNGy3sCo8ewk92nT4rDHd
	 mew9qUbjDoG6IXl/opqpQj3mvQCm+20V48ZBHgAPe4VgwFuR5K8hnM34Ehzs4qMQ2t3+w
	 aleoYCWb/a353gnp/iO0tQpEH5aj6xmrm2+aqI7phK+ATQ11jeGVHbVYEHZ01XNA9cw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035078;
	bh=2y1Zbw2iDEMog662/9+MIpiq5wYgw8Ez7DuQ+PqBbFY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cud/Lfe7Ihm5QjjTFXSzLBuDICQ8wTFUWpT0flgg04EKGZiGt2Q8VNMlUDgRuBiWa
	 OZrlkY4LFoIDYY8sbFssuMX28fexkA7gpmi0BkxGuGAUswYmA85dzJoHgImBriD9XM
	 ITc1rbO5DmFlKEfkF+DWATaEhYQhP1dFfPHVuKN7c8Phix5NG+b8lvu41W4UVfiBTe
	 VKTxgausvsh4o99EV/YM14bbfRaGBAWz2gRFquD6AfBPkV1nEsVyLyKLL44kWabOoF
	 IQtps4UeY3cK2qD9HVHkybYQlE9u/qlhjI5KvErMz0sGe7DOUfiJ3oRYl/dIe9c8ZT
	 9qBT0I6NoxPIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC7BF40B26;
	Wed, 23 Dec 2026 14:11:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40E1B330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26DC6403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IaFta3DkVfly for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 366FA40198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gF1vY9PW
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 366FA40198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3fxWkvJV5J9gN3fxGkty; Wed, 23 Dec 2026 15:11:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035071; bh=vWc1Nc7mkCBLtn2fw5j3p8SRqNKcpSd2pIXIghSZEFY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gF1vY9PWYanfCDtwU1xEJw8cCwYcoxbM8cqQYGZ9MV/iTd6Lws16xd16TQab6wnmc
 tlOD8nMB/G4DomoywqteyjNfX7IMx5C+e9XfRf3PIUP9qNnthXr3kpfFP8EcO35wQ8
 Km2Qa/0IqEvXk41q9mfoY7zfDEJhHtVkPntt+EIabqOGoqX1KCd5kYLShBaQGzNIUr
 PVPRTSFUuiXywh/Z5hb6+u/a7kBdSb6B2l2MeLRBSNdJ3Wkehixb7EMt82pKDyBTVb
 7kjLWtiBlMwU6igsljuojCl3eZP2TcHzTOMgfK4uVjheThWal3xxMRHrP9FL6FB4lH
 K1cDKxg0hGnUQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vladimir Savelev <anykey196@gmail.com>
Cc: buildroot@buildroot.org,
	Sergey Matyukevich <geomatsi@gmail.com>
Date: Wed, 23 Dec 2026 15:11:11 +0100
Message-ID: <20261223141111.3536913-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260924111857.3415076-1-anykey196@gmail.com>
References: <20260924111857.3415076-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLaonNkMdVi4f8boSOLE2U/4NOrGU4cZoDTSK6bbTKs7Fwex7N4Iz3Bm6W2L980VTZnd0vpV0w5gkA1i40i9DVWnzNc7Y1DenOqkZZBT1FoAK3vAgGz9
 2crcZR3jpIY06Za6iWVA8DEC0Z0tLST83IdjNboklJwiTv/S+QGMA9ijVAJep/gO0PlUq8QEg8D6Mogi28xo5xKe4COU/GNnt0YelNuszgFlvzXIFefS4jHu
 Hjq30YbHB0jPfY3DCI9MeTEgNXQZL86xTa+kjcjwhthr18gS93VUohMrzEhYRRNi
Subject: Re: [Buildroot] [PATCH 1/1] board/orangepi/orangepi-zero2w: add
 SPI-NOR image support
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

SGkgVmxhZGltaXIsCgo+ICtCUjJfUk9PVEZTX1BPU1RfSU1BR0VfU0NSSVBUPSJib2FyZC9vcmFu
Z2VwaS9vcmFuZ2VwaS16ZXJvMncvcG9zdC1pbWFnZS5zaCIKPiArQlIyX1JPT1RGU19QT1NUX1ND
UklQVF9BUkdTPSIiCgpUaGUgZGVmY29uZmlnIGh1bmsgbmVlZHMgcmViYXNpbmcgb24gbWFzdGVy
LiBBZnRlciBtZXJnaW5nIGl0IGxvY2FsbHkgSQpjaGVja2VkIHRoYXQgdGhlIGNvbmZpZ3VyYXRp
b24gZW5hYmxlcyBob3N0IGR0YyBhbmQgWFotY29tcHJlc3NlZApTcXVhc2hGUy4gSSBoYXZlIG5v
dCBib290ZWQgdGhlIGltYWdlcy4KCj4gKyMgYm9hcmQvb3JhbmdlcGkvb3JhbmdlcGktemVybzJ3
L3Vib290X2Vudi50eHQ6IHRoZSBtdGRwYXJ0cy9ib290Y21kIHRoZXJlIHVzZQo+ICsjIHRoZSB2
ZXJ5IHNhbWUgb2Zmc2V0cywgc28gYm90aCBmaWxlcyBtdXN0IGJlIGtlcHQgaW4gc3luYy4KClRo
ZSBvZmZzZXRzIGFuZCBib290IGNvbW1hbmQgYXJlIGluIHVib290LmZyYWdtZW50LiBQbGVhc2Ug
dXBkYXRlIHRoaXMKcmVmZXJlbmNlLiB1dGlscy9jaGVjay1wYWNrYWdlIGFsc28gZmxhZ3MgZ2Vu
aW1hZ2Utc3BpLmNmZyBsaW5lcyAxLCA34oCTOQphbmQgMjAuCgo+ICtDT05GSUdfQk9PVENPTU1B
TkQ9InNmIHByb2JlOyBpZiBzZiByZWFkIDB4NDgwMDAwMDAgMHhFMDAwMCAweDY0MDAwMDsgdGhl
biBzZXRlbnYgYm9vdGFyZ3MgY29uc29sZT10dHlTMCwxMTUyMDAgcm9vdD0vZGV2L210ZGJsb2Nr
MiByb290ZnN0eXBlPXNxdWFzaGZzIG10ZHBhcnRzPXNwaTAuMDo4OTZrKHUtYm9vdCksNjQwMGso
a2VybmVsKSw5MDg4ayhyb290ZnMpOyBib290bSAweDQ4MDAwMDAwOyBmaTsgcnVuIGRpc3Ryb19i
b290Y21kIgoKSWYgc2YgcmVhZCBzdWNjZWVkcyBidXQgYm9vdG0gcmV0dXJucywgdGhlIGZhbGxi
YWNrIHJ1bnMgYWZ0ZXIgYm9vdGFyZ3MKaGFzIGJlZW4gY2hhbmdlZCB0byByb290PS9kZXYvbXRk
YmxvY2syLiBDb3VsZCB5b3UgdmVyaWZ5IHRoYXQgU0QgYm9vdApzdGlsbCBnZXRzIHRoZSBjb3Jy
ZWN0IHJvb3QgZGV2aWNlIHdpdGggYW4gdW5yZWFkYWJsZSBGSVQgYW5kIHJlc3RvcmUKdGhlIG9s
ZCBib290YXJncyBiZWZvcmUgZmFsbGJhY2sgaWYgbmVlZGVkPwoKQmVzdCByZWdhcmRzCkdpdWxp
bwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJv
b3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVp
bGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
