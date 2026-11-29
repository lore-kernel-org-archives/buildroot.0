Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770C8606A325
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 10:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XdT8p6iD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=r6U71sOI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C3CD60658;
	Sun, 29 Nov 2026 10:11:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lOXj1DNox2FS; Sun, 29 Nov 2026 10:11:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CBC960604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795947090;
	b=Qt7i0gZp6z6p7nX6VmiMtYLnFi64jZSPGkwArblN1vJwgWKWqUr4FQIDQzhYhTkrBoqX
	 URd8qRA7ff+Uk9QmVeLoX6cN9jnx9+Pm0DdW9DvNQLNvmho1Oh0CbOF5J8uYjWy4doETr
	 f47QnYiwfFt/865Bi+gegPnTBA0maa8H/2AOHRH9ud0+lVSthfpSM9m56KV/AYej4R5dv
	 8/p6bWpnq0/6ITrMtiR+p4l5ZoKbeM54V/7Mtk+PB9Fr7HC4o7APTtYi+tKk1cc/LzSdS
	 FrADxw06KI4QoyMJ3mK5xuVCq18BhPDqOr2B1Wzja3Z2RKnxphJXKDAEnQIJ1DuF/sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795947090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nRtUT2sWYxkwePG0jySBrwTZOM5RRFA9MHlbmaDqNEc=;
	b=MLwbl36rMT2BSj3s3ceqj8qLwqZvJkfMP+RbsiZ+N6/csFNlBU3nX7XVjEDpQ2tMzzaQ
	 NGFL/sxqP5pOKKCLBNwyB4Ff/W+05uvMqfHS95ovQNkqMR8MD8/Odsjki6Y/w6nnya/+4
	 8zJ5ppKKeVg7X1mDCTn6qeGlee0UkbJgWM4ghDEl4y1pMu8Cj82r0XJPRsX/jvdvAKOj5
	 pABMP9fVQDwMXVHMNuJK9dbyP6LpFJlvEbj0L+G1Q3yx+2CgntZ2Cm2lw8cKir4VYvC5P
	 wZWR/MVgBEoizkPK6kO4qo/FL98rjGXP6DZqK/fDGFa5oJfDI1blleuBzYKFsu6lFxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=r6U71sOI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795947090;
	bh=nRtUT2sWYxkwePG0jySBrwTZOM5RRFA9MHlbmaDqNEc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XdT8p6iDb+L9CQVAkF077r20kapk3SJT4vryxNZmYDx792Xe4K4y2L/cBiVXVVf6T
	 LNdR0lyYyY3EomfnmfaI1tD31Ex/94LP0rOSnb/uFsQSlF4MN7qeqmkTsZXGXqFHWY
	 E/NWidf299GDl9sBa6pr+87bSOMeSGLoQAg0cEe7M2QIdoToVMaybfwLTJ/2r0NLXZ
	 R5iYhuNAC1GytzdLYOj1wqkiZY9HRkbpB9aT5XvRemv73fuO9fIFIoJbajYlGygckr
	 tj6CWa+sInH2464AdvncNlNXqD6ZOVJg79qvCDtw/J9PrRmNnyEunJVqWkwglYtgVc
	 bbu7w32kOkrpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CBC960604;
	Sun, 29 Nov 2026 10:11:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 671363C0
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:11:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 58D9060604
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:11:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZTHR4CBZvFRY for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 10:11:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1402C605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=r6U71sOI
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1402C605FD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:11:25 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=r6U71sOIwQlpSh33xEkYCaQxhkkNTrKIwLEuHAa2zL7OGRshEhD/xlgTcWEZfaDjaxhwaDbgl3W9U+WcMZM+uWvM3n6gPhTy8uUOaAIRG2pbz2s9gxtv55Ro4/PLtoR+zk9+XiGOzw+tbfZCxPCedPVpFd+ELo8u8akX4MiBk2kVo8iho8maKFyGdAADvh75Bjo8AmQDNmyt9C5A3WraSIANR7/H44iQeyuj3EOKOIRa/jZNpoghJDzVpFDCsolEdJ4sEC3+xfVgam15K0rBKzqU7szCaW1cqfpEAyJ7ZkxfgHJ5Hb6roiTL8MRbCLfsTl5UM1OzEbrUrwTDn5cSQw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=wdcxyt9C+bym3b734XeMFDOq/bri9jYFbqQrhl2jTPA=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1195042560; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 10:11:23 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXbsP-000000002hk-35tm;
 Sun, 29 Nov 2026 11:11:21 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,  Thomas Perale
 <thomas.perale@mind.be>
In-Reply-To: <20261129032838.3265767-1-buildroot@bubu1.eu> (Marcus Hoffmann
 via buildroot's message of "Sun, 29 Nov 2026 04:28:37 +0100")
References: <20261129032838.3265767-1-buildroot@bubu1.eu>
Date: Sun, 29 Nov 2026 11:11:21 +0100
Message-ID: <87bj78c5h2.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libopenssl: downgrade to 3.5.9 LTS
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Marcus" == Marcus Hoffmann via buildroot <buildroot@buildroot.org> writes:

 > 3.6 is a non-LTS release which reached its end of life on 2026-11-01.
 > 3.6.5 (2026-09-29) is therefore the last release of that series: the
 > openssl-3.6 branch has received no commits since 2026-10-29, it has been
 > dropped from OpenSSL's CI, and the fixes published on 2026-12-01 for the

"Published" sounds like it has already been done, so I reworded this to
"scheduled for".

While the upcoming security fixes are all tagged with low severity, I
agree that it does not make any sense to use the EOL'ed 3.6 series,
especially with 2027.02 becoming our new LTS release, so committed.

Once 2027.02 is out then we may want to have a look at moving to openssl
4.x.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
