Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62091606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m1MqbPpC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M4bg1Frc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E84581115;
	Wed, 23 Dec 2026 23:00:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id izxp2n2nJmFN; Wed, 23 Dec 2026 23:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3EE0A810E5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066816;
	b=RU0ESGatJKDRFjj6jdzVcJTBWoXsvVM6SMMvZLQ3jGUgjx/0scBLZh3PGkMqYpDcl5wT
	 KISzUr2em2yvQZYqZe00oGtSmSsFWaJ5Ce/pCMXh0bjICMLTNthwcxOzYnvS2ASbANhMf
	 XthtxfSNPOCVury3rxvoyoVd9K7vRFoTJbl8+kCSW664G0c+O0tYXtfJgVxHn2pqgp9/r
	 z3nI3EHSy1W112H3Q0bSuBwyGcIYJPhxvCzzmO+nxs1fDGOi/Y4VpGSG67e02PtSyn2EJ
	 jrX6Yw4+4dYRiET1dkEWt218K/6HT7Rcq5L29WZmBH4iiJlg/tP/Cvk7SaH0sDcPUcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6VYDJzLTfEWrHyGF8ePhIlRl4f7zIsGMz9TitaYjjYU=;
	b=Ve9G4wJXnVEQJ2RbPKi1JjMa/88SF1/8s/aPGa1kdimeSowcuRcOKrZPMs7un6XHiYFf
	 RCrD2N4el9GH+jk6V7SVejKLrbEo/i8m8xkgbq8P9mtaiQu2T9i4kfk482P7WqrLdCik5
	 BP1tQCl6M40oam9zpNV4JLXaybza31HWRcQcFjZaohRolcsHW6nyg4ADrbi+0x4sX3FhD
	 yS6fpLlOpmCZveHP6hIV4hNiBFLffHqyxsvbiZiIQK8G65spBccHBiig6nDsN+imrDIlp
	 eHj6huxZH4fgxIftjy8fXXnXIZciCA9a5eykFu2q7XgcHD5fS10qsOYh3jlo+ibbvwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066816;
	bh=6VYDJzLTfEWrHyGF8ePhIlRl4f7zIsGMz9TitaYjjYU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m1MqbPpC+cveMljiWDz/NLE0Y6s6D7k3C+TKUdJ6YJA1IFGSA2nkrGuiiOZ79xbGs
	 T5dqqzY3OsoOWsiRJDha7/cG4/PYF2ujEOzw6pKCvaU+r35KVueEVkrNQjtoNDzQdb
	 QZb4F9T/j0SgeV5nY5PmHp0KD7NJnXGjnMVPPLhTjgJxGlb06hzg7tdJHPdBCAfTlr
	 kkiVMPjgXpnp5Pt9JedJvLETuQrFmlBM2L/RM6BMSttyob/ZmXDKSFw3YTkc0eYbrb
	 +r9dU5ZOjiZ8J7o7H+/OifZZLZiMnJt069V5YLuDE5zzE0NBSL7TgPm6B7sWIXOjCv
	 RREEukXbJPXIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EE0A810E5;
	Wed, 23 Dec 2026 23:00:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 505712A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 425FF40CBF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7nJxOgI5GQIw for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2ACD240CB1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=M4bg1Frc
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2ACD240CB1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJaxSiQgFSE1gVJaxPx1f; Thu, 24 Dec 2026 00:00:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066810; bh=4hf1um1/hjJavImJYuiQatNK1xU0yz69TY5lsFUFDQY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=M4bg1FrcR/kZx7gK29zA0TvIQJfgberTYHYxRIuslBXt9PaBeZeCMNvNI59oFRrKX
 OUPf9b9Y53RqjckQ5mhKdPPbQrzEqRcYdqQoSoFZAnLkAgL8eccyaKBiclhFlvhOxV
 LjioV+XrStgZuDZTj2nxjRSjCK4gDsKh7wKyC/R5JRZFIfYG65JUWtl2f6QG7TLxi9
 c9a9LOEMR894icJ/4N4UUx3i+mKzwbM+jxKgxOD+aLC1Ip7zKdvzAOSZVbUjF2xllN
 qyFDyYn/Ri2Y9BQZtuj87DOgnpAP7gh0l4pe5cR24VjQleU43NqFtmCAJDVL0KJwXR
 y9YQFi4LeRMZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Edgar Bonet <bonet@grenoble.cnrs.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <c8467198-efc1-45f9-86ef-0726d06df295@grenoble.cnrs.fr>
References: <af8e78be-f4ad-4543-a166-b2527c0e9c3a@grenoble.cnrs.fr>
 <c8467198-efc1-45f9-86ef-0726d06df295@grenoble.cnrs.fr>
Message-ID: <179806681062.962175.3566475333244255487@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNJoa3HtxvQ+LGBJY/VrdmQTTMOFs4DuJ69gUlNCFeEWpYi9zGlqgocX4dymeaYbE5akm4ja3+tnwnriP6zcrPcwrxFno0fvkIKQNOrKPBTWLcXb9EZQ
 euZ42SzHKxSabmZ23id16i4b7cTCaRrUecN4dKmKELv4IjVqqoMxbOAFc7d1/eY/jucIerVrOSmd4bS+zycW+xJaZUMzfnYWa5pYwuRqK61WssMSU5BBfDRC
 LG1pBikPVIGZqQzm6eKbA/eTtnpwQzDzFw85ymgwIZc=
Subject: Re: [Buildroot] [PATCH v2 3/4] support/kconfig: fix compiler
 warning in util.c
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Edgar,

> ++	char buf[PATH_MAX+20], buf2[PATH_MAX+11], dir[PATH_MAX+1];

Commit 1f5095c1d3 already increased buf2 to PATH_MAX+20 on master. This
hunk now conflicts and would shrink that buffer. I would drop the source
change and record the current size in the quilt series as discussed on
2/4.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
