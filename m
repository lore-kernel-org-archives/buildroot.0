Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5CC606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SrwsKWJp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=GX7K/oXP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE1F040E57;
	Tue, 15 Dec 2026 21:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FN7Olqyp4Wb1; Tue, 15 Dec 2026 21:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F261940E3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368983;
	b=g4HUYt4uTsmpg4Olxcjob7Fxq40/aqrAfQ6xyPmU9L+eaz3dlMaUx4ivqCP+b5ZLH81s
	 xQCLhBv3LseG4C732Kmv5lsIpPfEwdH/rLNnKWnOcQI2LZK/U4wHGvocYpMdK39xsBTsr
	 wCHSvS6CbJwJjFBTbyLXc2bGCZi110tr+qBh51+tYGuXQhBoHKVOM8CWptF3fWPDjKVQ3
	 gigI88vHe/3QBlGMjm59xpPvDaP4KHTjXE0KajJ/gUguWwPj8VlsX8rvcOy0/APheQA0m
	 Gf3qHtoW28FUWt061faMWsadu7Tf68EB+hw2aDqM2R13+Gxw+jvYCGY3/xWuCR7eUWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368983;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GHAJwJEOy59rLg5LtePp0lEV2WO+s2aRRjZLcCYk3ic=;
	b=rmeZJ/kYVCtPMvRexnPOMa+5XqIuCOF9szwZF5YKf0dR9mxioQz+sRVEGVvrqac1JvcS
	 yZ1V9ZCGERoY6azO2vvqhC8AzllJuAxFq2vw9ajqJT+8aoIzppjmAJB7LAJHhID5jHPT8
	 ubW/0hBMAuELvttQPG5L9zGK5EtAJa454LjLiOL4CRME0B8TuayPjulC5Dczv+Hln7MyC
	 lZqCzJFuRN9q8Uwr7+Ky/P6sruto7DEcymFYREIG2AUU2IYy+PSEQI75c/ly1X4SaarkW
	 MzosAiOnGC9c7GBbmOySfgDXyYx86Ekx3gSqrUahvEPsOWCBxJEoycVp5B2NPR3G5aQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797368983;
	bh=GHAJwJEOy59rLg5LtePp0lEV2WO+s2aRRjZLcCYk3ic=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SrwsKWJp5S6bWzx8FYPt3Esy3nYkis4QefJXIhRQ/g283Nnr+kdpbQA8K7+Wlbn76
	 8g4Gc1TRCRSVU1F3JOxUok1KGKQ52/APV9rYmIrUNZa9/iqcPlC+fbcxxxB9oqiHg0
	 C4tIy2xEBVFaO6g27Sb9lNDnwHip/iAyJhRPAT9/3ailwA3lp4Ndi4/Ez7/+WQDdab
	 CNYbCEmzuyadSUvBYatZBbIZ0ufIwA6ByYtr8G1jQANsLghrkzM158CKhsxm1HSm7a
	 gi6X8nu/B8+83WdSlftPp+Y4rCesCdHFtVGrTOO81QGGHOENfWWoLyrCKPEPPG31Rj
	 vGHByOxIY4p1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F261940E3C;
	Tue, 15 Dec 2026 21:09:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6085105
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:09:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB7AD40634
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:09:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 346jxFxr-vHr for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 21:09:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7A97A401FD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=GX7K/oXP
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7A97A401FD
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 21:09:38 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=GX7K/oXPWdDYvjCB83SwOUxL3qqpyT2ShjbFmN9vhw2jWContgyVnLb+vE7lhJ9nzSyy0ut5HcE0DMrlgB3d4FvIvxHG/5HWbg7++K7uSiPQGDyo2XPXzbRIQ4rXMOTOqy2BtWnwvSsVbYcKl5/d1M8o9i88EGMON/bPigqilTijT4+YxbYrJjvqvf7h31nRToH3NLJwofqjwIubjEp540qh2O5FK9X1kkxWrQUqxlYpvHgDwpJBWsC/W2UAASVVL9VaUOKhm0RR16KrwSw5p3ZBwvJaUHcwv7189Q3l5qJyZ3iQDp48RRy5+YywiRdrb76uYkzOP2af9pAWucmgtw==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=eA5yRmvGIzlMfpXATu0wvPfzVr+l09hKHgarMW8Mwy4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1310804233; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 21:09:34 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdZm9-00000004Lwa-1P4B;
 Tue, 15 Dec 2026 22:09:33 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org,  Kris Bahnsen <kris@embeddedTS.com>
In-Reply-To: <20261215121546.3033960-1-giulio.benetti@benettiengineering.com>
 (Giulio Benetti's message of "Tue, 15 Dec 2026 13:15:46 +0100")
References: <20261215121546.3033960-1-giulio.benetti@benettiengineering.com>
Date: Tue, 15 Dec 2026 22:09:33 +0100
Message-ID: <875wwutfn6.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/wilc-driver: bump to version
 2026-12-15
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Giulio" == Giulio Benetti <giulio.benetti@benettiengineering.com> writes:

 > Bump to version 2026-12-15 to fix build failure with Linux 7.1, 7.2 and
 > 7.3.

 > Fixes:
 > https://autobuild.buildroot.org/results/3fa6f79b20053cb7a86094b819918ece9bd92a93

 > Assisted-by: Claude Fable 5.2
 > Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
