Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25E8606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 09:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kIquBPB8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=XjlRBHk1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96E6960657;
	Tue,  8 Dec 2026 09:16:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MclbQaFnXuik; Tue,  8 Dec 2026 09:16:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B64B605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796721380;
	b=loaHK/im1805CKDA5IQV6CNzpx7D+YeQskcbRaOLEnPCijkkFoacV1/aNBcaiMcUUinS
	 ylWI7++7ablByVyizDWlO7NukXGLPKPz78urKdU0o6PXg3yudsxUqlxqvmaVbJYJiIf5I
	 ENpMegTOxG5edv4FsqYThyIUrAPajFBYVz2Ex/OX2KZr0K+amZEQ84VHCA0nCUq+9JFej
	 SVM8TCWyeQoEXVj+Ll6f8QtSTAwc87IdvdjQmTtzQEpP9tP1ynci2wsCIeldQNG2DsUbd
	 v4oyj6tLXk7/2Et33WYRMFHSOk8av2NwMO0nHI0q7x5dBAwbE3DylO/gTm9XZlr7TCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796721380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RFh6qNOW15eVLF2qFgvWjVov4/X8N2YtfTdtEKEWBig=;
	b=b0hFnvRyrkFc63Wul3hue45nW6owBknLORuHwD/bQy4WtlO4xGGgZJmCAetjKv3KcFEf
	 a8RE9NxyWesogSEUcrFX7hpxkps6Fux0HzwMOl85Q6s1LH3LiP68myi/PtqTCLQly4Iw1
	 7AzXhby9oKLIz1hjcUfPzPzkNbSKIZeZBQvshzGDAO+imKQVVC1dWq6OPgrsHQzTHFMr1
	 qfleyNkGd90KZbBzCi3jEpx3CAAfysNvMQhe9aD5geEpqDBbvDvNQQO1LMzApZ5zpjVap
	 GrH5fb2Iiajj2T0VkR+MRUQwb5rzIKZU1dB7mObfIRuLQ0+5UkMg3ELSI2mbzXPESOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796721380;
	bh=RFh6qNOW15eVLF2qFgvWjVov4/X8N2YtfTdtEKEWBig=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kIquBPB8WUc7VZLdRl40feaeTYY6Ysq49tyILeA51oOCzRXTw2x5xqGl/4qv/DTKu
	 aAmReGQnwro81cab0pPDA3IuaSMqlJXc+JHZ7Rgsi0Y2LRVd/UE6r8flBh/vUXXg4x
	 uDpYNhcjYi9o2oncu1eJlbGoKLZ5vJrWCgkdSe4Hb/h+Yf9kIZB8SwR+4sUVQ2j058
	 UQtIEZdoVhjoiMLVlQpArTkXYK9EbgstdagzmRioITFyIith76Nq2l8ZJZOIGDdExo
	 TN4e+gonM8lYqWI999KDPlcyU261mwG0M3tXeSt103Eyj1X30WDhicYvrYJ7Bn4vmC
	 xsq8E8bbH96gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B64B605EF;
	Tue,  8 Dec 2026 09:16:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B9E4C2BD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:16:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB074400B4
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:16:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eyrXa9pqCdx3 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 09:16:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7749C40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=XjlRBHk1
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7749C40087
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:16:14 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=XjlRBHk1jjIp+8v32/tc5JVTlLsTUOhAwNweElZrwU/cUFg3m2jGxohq3oxgNyMS3Fq/ViuDdpmFd08ah9eDV8aCkvCh1I8wAcs0AXA/1xhrfDVkqFi7hqeECubQrQDJFlTEbglsSUMQH/ghrnVkEXQpAqIdwaobN8n/YVKhlskxyl/Jznz6xb8t6KRfMZSfN07l89LBAP1hxzLbivKNvqwDBHHhpqSTcDo//oM/xYuEdgURr6RxwB8D8xoFs1d34OTqRvl7JdZvxOB9hosCz59/+dF8NfZGlA5WDhpdsmtD7UuSlnXknNTVpLGMF/QekfeNDH2lxotE6Nr64MWAcg==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=IPd1JoKhLXWu4kk5oMh4Kscyp6Tm/JUrA5mFdzH9HRI=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1499976455; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 09:16:07 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xarIs-0000000Gx3l-0nP6;
 Tue, 08 Dec 2026 10:16:06 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org,  Bernd Kuhls <bernd@kuhls.net>,  Eric Le Bihan
 <eric.le.bihan.dev@free.fr>,  Dario Binacchi
 <dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207213142.355170-1-fiona.klute@gmx.de> (Fiona Klute's
 message of "Mon, 7 Dec 2026 22:31:42 +0100")
References: <20261207213142.355170-1-fiona.klute@gmx.de>
Date: Tue, 08 Dec 2026 10:16:06 +0100
Message-ID: <874icoyvxl.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/eudev: bump version to 3.3.2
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Fiona" == Fiona Klute <fiona.klute@gmx.de> writes:

 > Changelog summary [1]:
 > * add --pidfile/-P option
 > * correct an entry of the software radio hwdb

 > Use the new --pidfile option and --daemon to start udevd from the init
 > script. Udevd forks after opening the control socket, so we don't need
 > to probe it any more as was the case with "start-stop-daemon
 > --background --make-pidfile".

 > [1] https://github.com/eudev-project/eudev/blob/v3.3.2/NEWS.md

 > Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
 > ---
 > That was a very short time from me opening a PR to add --pidfile and
 > upstream release with it, so this supersedes my previous patch to
 > patch it in on top of 3.3.1. :-)

Cool!

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
