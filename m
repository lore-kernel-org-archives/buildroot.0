Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3614606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iW8Ebwn3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=yTiJ4sv6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B62AF40688;
	Sun, 13 Dec 2026 20:42:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WsD5Ezt4xBgV; Sun, 13 Dec 2026 20:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D664E4068F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797194573;
	b=hgy+fLJ5zn/7elyi8jS7cLLr/9GEvjBFc5sYkDkiSGLFxJ5kRkPO8n+VA73Rq/HRGTl/
	 m2jYCEr15nmP50QxjaP03mmXUbvqZcRbMKTriFyNVERLeg+GruI0vEgH9XMR/eHdgvwKk
	 IWmfcumEQnmFdGummw//RBh7KIio8nGfj8vmaeWUisFLfp9Ea8FblIMDJvhNKcWACt7g0
	 aF6PYqmlcyWD+6OG+b3gQAxS04qy9LcP+Y8F2PzkABPy4rrSbkamvc6pNRstPsHqi7FtV
	 4J/pyup2u+1P9oH7+UC/wmypl0I5TAHJVykiyyOK83j3lUIxpizsFdMzQGVDzUZBfrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BGpS2XXPOWx/lE7O5+jmcHzqr5xIxTexeT7bOLjUDkU=;
	b=aj7ccLzrflkYKTIV0lwEHNFjOnL3Mh6Wq9se+ZnHa1qyeYfoEkeoeilSh39/lkQ60UmO
	 FzMc5mn3NYCkaj5iHyzUdG7YNxN76CN+YV3dtQx+8Cs607tN9LUvjXL420A2LebsCrBNt
	 L3OC5xUP/mRSaX2bViYN87Hzpr52eCLttlWaz0ratPgvhbRdiabZONUnO7TEeXmPX8Whh
	 vcaUbBZ7epYcJudDeg7I18FrENplS2whdMJNkBMtTTq3ZiD07SomVMqg6QvN+zptoYyOi
	 UP6M1ccRtgjH4WWbEa4PgTAX5p1PEf6UXprrfHCcR9F+LasFGabcjKbcpRHUvB0qucg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797194572;
	bh=BGpS2XXPOWx/lE7O5+jmcHzqr5xIxTexeT7bOLjUDkU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iW8Ebwn3RM87RvfbhGBUO7LsqxCvCfVXMTOa0GjrAjShLaSkO/Qbj1Xrf6BLsBHfD
	 FA5o06DqRNvd/nIBEj1zbA4QQXijr+gyOoWxkkjWyarCEsaP7XGO7R0vmXVtWVt0RT
	 7fYxk8MWN18LyiT6x2OemIpsHRGrfQ77rKyAdcTwdSxqBoKtDRGpxnb6CrGQu1a9ru
	 aCOGel8MYBT1+T7fPThsjllcsWHDVLfBh3jSQUiRgJKsh5dqAwZk+8w/JZ4fEBFGlH
	 gameu6FQ878bDdAjNagDSY2UMtyIwukybWJY2n5JESXTBwA2KRcYvdrOjcUTWrjjqB
	 ZK4CWCHNBMiYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D664E4068F;
	Sun, 13 Dec 2026 20:42:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BEB81F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A51C46063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bdpMpaF1KAJ7 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38B0560606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=yTiJ4sv6
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 38B0560606
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=yTiJ4sv63n11KPAf8NJ7Y0xBj0whj0cQR0Qs5E84xqa+B1cP5pWuooMHLVhsu4F9XWFud7nAVw6TUPSuvg/W+VCq6nXDDegwPBwy5hHgDnP0z/r2PBZUX4DghtjKWr0U2k54lDxwuKcOJZUqr14+UewXwgDefQlgdSEhxBJXatCZmAqijEzQdFYniU1BYnzeEfxGCQTKmjT30EFwbkLY+mebn1mNHmkbJYoyrQXOL3XS+ycHc4V3gL4+r211xbN78n5nBQGZDz9EH2ucAQZkqu6JAMvRLAyVCxiQQew/cQVYpjnBHW6s03yEUn0H4lczijslGCM3ybqAj2b7EqLghw==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=YDUhpf2J3JinVpqcl8Rk/yurTVsmpq39IQSEI3SwPSE=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -550402384; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 20:42:45 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcqP6-00000000p1v-0N73;
 Sun, 13 Dec 2026 21:42:44 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209214837.3967289-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Wed, 9 Dec 2026 22:48:37 +0100")
References: <20261209214837.3967289-1-bernd@kuhls.net>
Date: Sun, 13 Dec 2026 21:42:44 +0100
Message-ID: <87zeu8j4jf.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/dropbear: security bump version
 to 2026.95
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://matt.ucc.asn.au/dropbear/CHANGES
 > Fixes CVE-2026-146431 and other security bugs.

We only use the bundled libtommath library when bulding with
BR2_PACKAGE_DROPBEAR_SMALL, so I believe we need to patch libtomcrypt to
really fix that CVE as explained by Matt:

https://lists.ucc.gu.uwa.edu.au/pipermail/dropbear/2026q4/002409.html

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
