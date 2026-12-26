Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2628606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VMfJVEJL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N9vIhs6v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF3FF40AA9;
	Sat, 26 Dec 2026 14:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psk2ouBGkGhV; Sat, 26 Dec 2026 14:07:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C6C6440A61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294022;
	b=lP1UKoMwV78A6gTe/Nz1YkZV3uIwzeoyHRgGz0xm9pUBV6h0dvDOIJ1L9jJugAKz9vNF
	 f3iK+WD4+nQHpvEskF7iTawzOGBV/wfaGz45s/1gJ29kDpaB4oKdoVvnGodeep84rTLxy
	 k4hfbEM3Kbwgx4gux4sq7eQZ8cMas5uT244sVq3YXxlausiRB6Puns7dplDK1g4jG2QdP
	 Hqo91iTjbVQmX32FS8c0NhQM8pBsMXVhYhwRkFCJwKGNh9+V9t4Vzqrcpzzt1efhKdmC3
	 D5SRVDOcZWY31BI+epKeDzHSsI9AwEFSrB3pQ5TuozwLUIXDTh238vCHuBDkCAGejFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294022;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PFl/8SRugdF2taqcmyAomw2HIG8ZDDXCKwrTpTO1QIo=;
	b=Q3S0lmY66EQvf5ObJ5YloTNQznkKggwxbW9yL9kZklCfSUT+TTnAcE8fsgvvOpgilcEK
	 uykoBg1gSMrZMFN0BEjOgoQeDu7KHWSNI6m6svqQLUuiAsx9oj0bcBNmDpigpTU1hkM5B
	 sikOumdk6dfvk0tyKuC8jxCa1O11vWXsPE6OgeRntCTSwyfZ9kY7kuZjmQhZ6/pZaN3t0
	 fyMfWNLd75IDJhoan8wPN6I39615eU0nP1PAjrTpYVbdXHLD4VGFpFrz/UXm/RgYxmUFK
	 n799Qath3Km+b7dSCI42jrCOMowVv7d7nawLxgy28SHqIGmE28Zm1L6QUi4zMSJ2HsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294022;
	bh=PFl/8SRugdF2taqcmyAomw2HIG8ZDDXCKwrTpTO1QIo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VMfJVEJLiK9GTrXXm/yj8UvKq74JogVSkDv8HAziNGCpsnlVT7uA3nYEwPE755d8K
	 34qcZhes0JRrNRcQNieQdXkFN2TJgWdd/RjWpVNLoROR7n2/McnAGsu6nWLQyli/V1
	 yV5mvnbD3YTca8cEL06sSkPYam1oTnikSXnRkLcNP/8oppTteaMeidYY4LdAT8s3Uj
	 642yf61ugZXJMK3mebWGL4w9oCGGV/J0qU06lJ3xNXBfWKuX+/wCy9WW0fRSl+4weF
	 v0ZmujVjKj2y2oPGNyY5NAePQiot155wfW0NSc+tYpcn4j2xgc0qjP6sj8tmD2bo/V
	 gVnOqOAgG5ypw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6C6440A61;
	Sat, 26 Dec 2026 14:07:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FDA12F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42041808BB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YNO0fgoVYOer for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 66719807E0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=N9vIhs6v
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 66719807E0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQ9x7Wvact6mhSQBxIJal; Sat, 26 Dec 2026 15:06:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294015; bh=8X601ONOSBsoA+zMNeOsgr3SF1VmhNQp7xIlJ/oBCCY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=N9vIhs6vOjlxF7B6VZ6I9IDFLbdCmwGoEPr6FfMqxpuTTXewm7TM32wkn6K7HXQhV
 CznNqckuWOyD8Xc6Wn0J2L2zRXkQMC8b6W2SFLLXQnn4NqVyKHm3PsRjk+Kp2hqxiJ
 wbsYqyf4cuQiOjR52PjooFbngPOFUgJ7eLTXNtu5oXXhY29PAvN5PaWIs4+hPpz282
 ojBPWb2jW85Ju36ox5eeJ0/NdaWTXNDMeM3g+FP2j05cEAawHhG9fpwJ9drn7282JP
 jIlBKMhq6w6QBfNhHCMS1nXSKKE+N3fkzE2z6KkhXPd+GVKqvlg6eiqCdkFDQfxW90
 b6UZCte3fe8Hg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-19-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-19-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:55 +0100
Message-ID: <179829401504.3112765.16388592451601352961@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGfckb8Tibocy1k0SWW90VMzfaC9L9FgqnbatIaKNStlQd+MAPvDtSiNBAChBcxeU71rMzPUFFT29xeE16h+CjcWw/5cegMWI/R/8p17k4WPjnVuISm1
 MxqGDk6sPNmGJceByAhabJjDSpOIwWdu00lsqOKYU6xmJ+InutagRH2dbt6xZonOCVx57AfwhECD4z5PiDgwI8OQJ5nJirtecjt2PB/kZNh2QERQLRy7h+2t
 EfG8XO8zFeCsJAPVK+J2G/Zw7ZA9HMyEndYexTD6MzEGdk5B/75hWClHbGNlVoeY
Subject: Re: [Buildroot] [PATCH v2 18/23] infra/autotools: warn for package
 that autoreconf without libtool patch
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmxvcmlhbiwKCj4gK2lmZXEgKCQkKCQoMilfQVVUT1JFQ09ORiktJCQoJCgyKV9MSUJUT09M
X1BBVENIKSxZRVMtTk8pCgpUaGUgY2hlY2sgcnVucyBiZWZvcmUgaG9zdCBkZWZhdWx0cyBhcmUg
aW5oZXJpdGVkLiBJIHBhc3NlZApIT1NUX000X0FVVE9SRUNPTkY9WUVTIGFuZCBNNF9MSUJUT09M
X1BBVENIPU5PLiBUaGUgcmVzdWx0aW5nIGhvc3QKdmFsdWVzIHdlcmUgWUVTIGFuZCBOTyBidXQg
bWFrZSBjb250aW51ZWQuIFRoZSBlcXVpdmFsZW50IGV4cGxpY2l0IHBhaXIKb24gZmJ2IHN0b3Bw
ZWQgbWFrZS4KCkkgbW92ZWQgdGhlIGNoZWNrIGltbWVkaWF0ZWx5IGJlZm9yZSBpZm5kZWYgJCgy
KV9BVVRPUE9JTlQsIGFmdGVyIGJvdGgKZGVmYXVsdHMgYXJlIHJlc29sdmVkLiBJdCBjYXVnaHQg
dGhlIGhvc3QgY2FzZSB0aGVyZSB0b28uIFRoZSBzdWJqZWN0CnNheXMg4oCcd2FybuKAnSBidXQg
dGhlIGNvZGUgdXNlcyAkKGVycm9yKS4gU2hvdWxkIHRoaXMgc3RvcCBldmVyeSBidWlsZD8KCkJl
c3QgcmVnYXJkcywKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcK
aHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
