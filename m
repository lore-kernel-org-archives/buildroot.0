Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1FD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WD0tNqO4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WII37ist
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E14960653;
	Sat, 26 Dec 2026 20:06:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YB_Pmcxi5PsQ; Sat, 26 Dec 2026 20:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E8C5F60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315588;
	b=du/CnEomnhHYQfEW1zJD/2aAW8eA5hcJZmMUdz1eWWzq/jrfh17BLqRowm5wK4OI+3UH
	 /bOz+mh5VgTxOndBVSk/iQtWNNR9pDc1mfpBY5yDsF+f9xdCNVHpzWRNeb6o3Jj/aaVCt
	 hmeVj+IRaxt9/Mfjp77cvueuOWkws7jAedZzsI3UPXjGPG9h3q9MEsB2LnXRCPYHEp9/g
	 HlUXw+07MC93SmRW3Pr7ZWqsjW9RsWJi7PCqzleWgUTDoekXrqfYU4+hZDIVFHhAwujSD
	 AZEl63jRTrWkP+bFvJKDiryYmDkyLsnpYxBPPxvOKpjxoeSXF+oZQz89jq4RleH9thQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=APg4jBuZhl6d4MVDQHw8lVQhXmYUAEzqi2IfIjCW+AE=;
	b=os3DTBu51EgsLcAvJNTJBAtupgIJQLoPiO0z2p5x1NovpUQa3tluBN9oanoLfMjSPZGp
	 ZRnb7MRyZLq4tnq+EKmWiNB44xTqqu8pHeL/8dG1L848CLDUQ8p7htGC413jSgJt/IwFV
	 mbM80rBbJrll1hcITdjRvnu6RXJXqTrd8OCBKJCEwcGTfqpIOTfsyQV3hLDpwvZYPljrU
	 IjSyQOrD81Unirusxr6EBQRNMZ+EVZf+9nox0TMDkQKVkuCVcialM6N09k6UkUSNcjsAL
	 EgZMVi1qV7spLmBhS0IPOZ/lez3pvhTL+h7ZSroKVwtk1xe5HSyKY/cmzkSkmB5GnJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315588;
	bh=APg4jBuZhl6d4MVDQHw8lVQhXmYUAEzqi2IfIjCW+AE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WD0tNqO41lfkf6lLaKFDKubVLgPQMMo7zP4brgc5upZb96ojbDgU4TZ7iDIU2pRst
	 M+seGJYNG1Q1QxndlCK3jhay6fPbLfgExaOiwf1Ok9opp25OgjgCv4gkyUTTljnksx
	 3ywMpwFUoN+bSlR70omIff29ehtQkKIOu/FOXkua4r/wq0dkw+cOx7uMIpPu2LAzqI
	 xINuz7q8fYUvyFqB1/odk5LJihQFJT7Y4ghven8Mshn/0IQ9GXDNgWki/YVbZ76bB3
	 5JP+oCX4xPVZGICh6ynTLe2hhD74UMwipo5GLSDQJYHVQb5uSkbRuxR0NneTIHMrD+
	 9BQLyqRHDoSzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8C5F60600;
	Sat, 26 Dec 2026 20:06:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BFF1F43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E44D405A5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8hvlRTThiOYI for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 439074059E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WII37ist
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 439074059E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY1zx9uwJct6mhY21xJEpU; Sat, 26 Dec 2026 21:06:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315581; bh=5w9xByQOry+XYnRdGs3l7EHAB06x5//OPq01vCHvWJY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WII37istdLhJ1W4dBQ1sjGhmhtVBANedJhAXECOyj0QnRzJsnqYeMHlUzS1XUBq0t
 3Qj6q+DV3fHEBNdrMpODCTXKt5GXyc1O3ZBG6wEBiM+Zi6meAPYuXxvc4PbdBGqTWg
 oa83/ZEBRz+wCu8iWOxFH24nwTMhfVJNGoqPtnnKHSA+e8sW2yxq27qIC8wlhYD8ai
 mLUWeRMIxPRD3zu/WKPGvO3b9VwE2KGKXGPhTZJOSXTfj/G5qqtd6/Sc/YFeyi68gp
 Bo40XRQ95B+BFSES5OhRaptcmrDILLU/DGEqaHSgyGSE+/RQPySqbFud4TSViu4lFx
 +kfQEvlUpjyrw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Pieterjan Camerlynck <pieterjanca@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261120101039.3397958-1-pieterjanca@gmail.com>
References: <20261120101039.3397958-1-pieterjanca@gmail.com>
Message-ID: <179831558142.1338684.9881669361971573252@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP9fWsUBxzMyDhUEEGJrzizGANWKd9B5h1YgtrzNUQtpsawzL3+3oBXvNQgNDXY69qEIO5z0KjwgISHaYpPy7IeBonkYoy1McE2eDettwayXH82kRA70
 /ba3mnejKsEa70pU8SvU1j1SzTpOsph5aVewdTbQpz1mILxW889S9RSA011pQX2T+R6gNpO/6RMPRIyyz5/6EWqkRUZ6RROciT13R3XkEWOaGhcx3/knSQj2
 ygvQJQ30W79tVJOJEB7/WnG6aafwVv1/qH42huaVpGk=
Subject: Re: [Buildroot] [PATCH next] package/synergy: remove package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGlldGVyamFuLAoKPiArY29uZmlnIEJSMl9QQUNLQUdFX1NZTkVSR1kKClRoZSB2Mi4wLjEy
LWJldGEgYXJjaGl2ZSByZXR1cm5lZCA0MDQgdW5kZXIgYm90aCBzeW1sZXNzL3N5bmVyZ3ktY29y
ZQphbmQgc3ltbGVzcy9zeW5lcmd5LiBUaGUgQnVpbGRyb290IG1pcnJvciBzdGlsbCBoYXMgdGhl
IG1hdGNoaW5nCmFyY2hpdmUuCgpPbiBjdXJyZW50IG1hc3RlciBJIHB1dCB0aGlzIGVudHJ5IHVu
ZGVyIOKAnExlZ2FjeSBvcHRpb25zIHJlbW92ZWQgaW4KMjAyNy4wMuKAnSBhbmQgcmVtb3ZlZCBq
dXN0IHRoZSBwYWNrYWdlL3N5bmVyZ3kvIGxpbmUgZnJvbSBERVZFTE9QRVJTLiBUaGUKb2xkIHNl
bGVjdGlvbiB0cmlnZ2VycyBCUjJfTEVHQUNZLgoKQmVzdCByZWdhcmRzCkdpdWxpbwpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGlu
ZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
