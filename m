Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6877F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y0mdww9V;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=YQ8ERFbt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4036A406F3;
	Sun, 13 Dec 2026 21:24:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L59dzRkSLgOx; Sun, 13 Dec 2026 21:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84853406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197063;
	b=K07ajJe2tV7pPeshk63dz8Eq9znWPEezQJuur49zcc0YaQ0d1I3sc4qUMlxgANO6GPld
	 5ae/MAZvSSRx3o00RuLWqKzOdqJUjLTDVilSZZiOXDyW5UK8AV5UNbeiWTocqRVSg2dhk
	 xqTi27Ven+ml84PbhxsiIbQKouZd1q7y6MwrVvmQh3DTG5hFyuf4sQLj5wNVkHlpds6K/
	 YaNC0TqxkvWi5NNxErDQqsR31urYsCYmQMHNM4R3sdw9vNCQy7ntUnyp5KH+xmW2y6C3Y
	 5Bmiq7v2TovY62AdPHngrfYCR/xZbp3u1D3F/VPxVDYbaI307rgEt1EJxVMSCjgx/RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xkr5YRYGUGeFOhjj1J4nuV793t6fH9QKi7ogipnVfFY=;
	b=FeOwRDbt6aZ3C4ySL5AXiQmzQ3NPk6AyE2ZG426/wfABHOh1I7zcCUHP/pJGkrewdAzP
	 ujjtGBAELWnJ48I4ccXLG5sqv89Wuj3FPXk3QAoO8WnB7lx8dscwvGhzISBQPm3LQ/cLU
	 wzn//b4SM3H6QS0wZbiBWVh+oMvfaNzQ/e/3157PKhSmM3VduuN0xSlxRgnnhhJiV2tkk
	 iV1/xBN7l813wLJOWDFOkW+N3s7+V0Rv/5sNpTn9Qr4WnUCBeD3rN/cBvLVueIzhFeC/p
	 v3+tpWwoP1xzIQAjupzB5hysAUGtGz19TBcI8CnqkiHlqXWEClS3RFwdjvXSpCbZiTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197063;
	bh=xkr5YRYGUGeFOhjj1J4nuV793t6fH9QKi7ogipnVfFY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y0mdww9VfPLXPt59IXtk7SoIoLHO2Ueuy+9cTlzqx539K1KtQbuR3R/6HW9AZS9Xb
	 Ra14HsYZ1NThv2yHGSDvVkjR6KHNuQ2jRu8T3wCfhmuX2YzbSWv0q9kFc6bK5G4LD/
	 YFqPezPUmN2eFAza9mKAqZaxTRm9MISgFTeYl3iYOA3vNZ+7qdZZv+HsNV3GPxaa45
	 aciqiPTyf89It+XTKqAgshhj+0T77YqjFCshXaUOHWjzKSgqZSHGJY7ycAADUMYL6z
	 qf2sW+mxLly3v/SOJpszA0jmEaN0no0v1c0u17tdjyM7hc9cRknc25kIHq/cf9ImLR
	 sh7n7en+jmmRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84853406E1;
	Sun, 13 Dec 2026 21:24:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7D6B372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C917F80E08
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3y-ilQ-i-05 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F049980DF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=YQ8ERFbt
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F049980DF5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=YQ8ERFbtycF1nbW78kFt2GnAPEbLVIpke9bQ/H6twvBkIWJEzI8BbzrcLOSVPys4Q0zVhl5bflQF2/rUHpBSsAS7T/jhavzfge3PQ4qs8jHMdGrvoEU9GWVRwhtJKCucRbFtPK785E7XORudzIunc0GhWSh6oJFTct2J+2DtBnQLMS9jB0ZRaIPVf5wRdAdnrQPevD8UlC0lr0K08f2evDCVcae8Rv0e/gLLmN46YqE1OEULCM3Y3EbhCihP2p3rCxwSuBZjPgnEnAlOxIxioGFwtQMznN8uMC/LwYzl/OSj26hjFROUds1CgBzeq389WZHLwulYzBPJGCkHx1BBTw==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=cc1YL6wCmERzmDDux22fWTrC+D2wB92DmSleFcdgORE=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 987628587; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:24:18 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcr3J-00000000rcX-1khd;
 Sun, 13 Dec 2026 22:24:17 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Kory Maincent via buildroot <buildroot@buildroot.org>
Cc: Arnout Vandecappelle <arnout@rnout.be>,  Kory Maincent
 <kory.maincent@bootlin.com>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  thomas.perale@mind.be,
 titouan.christophe@mind.be
In-Reply-To: <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com> (Kory Maincent
 via buildroot's message of "Tue, 8 Dec 2026 11:48:13 +0100")
References: <20260202174403.E53BD8645B@busybox.osuosl.org>
 <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com>
Date: Sun, 13 Dec 2026 22:24:17 +0100
Message-ID: <87zeu8euwu.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [git commit] {linux,
 linux-headers}: split hash file in before and from 6.17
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Kory" == Kory Maincent via buildroot <buildroot@buildroot.org> writes:

 > Hello,

 > Can you backport this patch to the LTS branch?
 > I think people using the LTS branch will update their Linux to version
 > newer than 6.17. Without it I am facing a hash check error.

Yes, I ran into the same issue recently and pinged the LTS maintainers
on IRC. Pretty please!

In the mean time you can hack around it by dropping the
preferred/GPL-2.0 file from BR2_LINUX_KERNEL_LICENSE_FILES.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
