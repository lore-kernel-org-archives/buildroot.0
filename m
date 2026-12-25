Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D151D606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c5JcMmM2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E9F9408A2;
	Fri, 25 Dec 2026 14:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KMvedKhEQBkK; Fri, 25 Dec 2026 14:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CC5F240961
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798210079;
	b=YfT5Gf6pwXWOpUoxkmFGgCT+AcBCwR/dFAuYHRZr3iMWMbPaKWsqhRLF0bKvsFG/aFc6
	 JagvfxxBsR07SLBG0ujB9P4ZCQIw9SVxrPJJBw6lseWS/095F9zU3QY4y5q5/xQ7PQGm9
	 du4U2OAXnDcJ1HZkvVga4WckWIKQt/+sd0jhMyKhjxx4obvimBv3j8zNW0geaYj64XoKg
	 zVwSPxu7T0wA+pYzvz9yE6c+32P4DBCDSmdnt/Z5nCDC6CeBdyzv296ITQz/LDM5i3ljE
	 zhCb5jLp9hT6Sz/qYoXi8Yr8H2WrQCJtfL5OFkEqgYn0h6nrnrDerM/T/tolZl63ShA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798210079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZFNFx9Qp9xOLoj2qNZ/htyYf/Sm2UNorJciVxnzpEwU=;
	b=BEVuLdLIGVUApL9sI3u4MyxTOtirFNQqkM0QTo6kyZe0FuY51rB8TfYNLF5BJb+inb5R
	 C8nbfvA1gkJprhJK4E95nkQ7yA5yVExSJV+HDo3pgxgsghoy9v77PlWVpMVc9QQEPC5MU
	 +KSEtMZPunp010jWT7ZNLLTQ+s6IYa9KT0nn2uVt4wh7qW4DW1WiI331t+AmUzjg9/JVn
	 5573EUg5TgJlzAXxAGuRYmZAFZmzzvB3dAnlxwm9YKXtAiQmbwvGE/qxS/iBDDhJaFDP3
	 skJ9jVxjwwXMQkpWrvk0sMaMj3n4M7x+EtzFoM1enqlCpOL9MgvA7g/aRRCe7dSO/NA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798210079;
	bh=ZFNFx9Qp9xOLoj2qNZ/htyYf/Sm2UNorJciVxnzpEwU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=c5JcMmM2Gtop7TGwXmRxdvc/mqCXZvSFZbWNtXae/SI/DNOwX+kcMHWoLKZYkBoE+
	 7tHUWBk9AV9T+gh8lzEOEd7kmYCHGsox5144YuOSfGZGbKj0fVrSjepEseF+4EbgHf
	 S95tHAr/6dwigQBcz/DJiJGwwInbuZyDmHsoiF1Wlm0cCrQ00HRaoZWHC6vnUNENBO
	 ZPOr8CRo06/FjDEm4O0K02V+oPXiUulO/d9hOc51EtaY7LGRKSR+bSPtLxMULfcZ/6
	 yiMx8Cq1K40oRDhTHqAfh4FMihfejiNRooK9XvYVTmvAELyPm90mxr8VoITtPuLUor
	 IRJUBlCC6Shtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC5F240961;
	Fri, 25 Dec 2026 14:47:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C49EA6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA65B40961
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5O95w_i3hcj6 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:47:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CF9EC408A2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CF9EC408A2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:47:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id CE6051A1C0B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:47:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8CABD602EC;
 Fri, 25 Dec 2026 14:47:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7C93A11550051; Fri, 25 Dec 2026 15:47:53 +0100 (CET)
Date: Fri, 25 Dec 2026 15:47:53 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6B-bDYP9ER1RwU@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <7527b345cf5fe6ab587eaf175a3a2b7a16d1396a.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7527b345cf5fe6ab587eaf175a3a2b7a16d1396a.1797161636.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/4] support/testing: add rtla runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 03:10:46PM +0100, Giulio Benetti wrote:
> +        # The osnoise and timerlat commands are symlinks to rtla.
> +        self.assertRunOk("[ \"$(readlink /usr/bin/osnoise)\" = rtla ]")
> +        self.assertRunOk("[ \"$(readlink /usr/bin/timerlat)\" = rtla ]")

I don't think these particular checks were very useful, so I dropped
them.

Rest of the patch applied. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
