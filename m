Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9C4606A69F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XC+3LmN4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=LYCpN87D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A8A440E12;
	Sat,  5 Dec 2026 10:08:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y7BUpsD8pUWE; Sat,  5 Dec 2026 10:08:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 844F940E07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465307;
	b=FqI/6kk1azOTqUj5+HhVoUPNIkIMKIjKRQ2J1fsEYmDjqn81Vd/4Zd/YxeWsirtKhUDV
	 ksc42a9FyIK1ee+5429ulHFp9V57LndLj+g+M/2Bdet461LvKzHGL/+Lvp1r1HdBvP1tZ
	 z+E+DZX+HvmxC5kvkeEKjzTMt9ApnyAD1nDzLSa1P66yM5w/IPTh6wkOpocce7DhlDunj
	 EJTDPzOasHOUlfJ64uNLjzodl95WX+lceWirkjUndPGj2U7OwqGqyNzrTyHv234pcf1DL
	 Z0HjFrWViHiGVNsPv5QCuG5YOqo6fTjE1lYIQmmXh90zoP7OHKOu7WxR/YYDM0dS1vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465307;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=miDfgyLqD4JUdmAOFCrS+qiZYSzP0RhcvNEWri7bp2I=;
	b=hBkQoOSChxcxzId3au6trRiR0HhJOrac+zfW6HVKZn9+1zsK13YWBKJDKVmVxQRjpY8s
	 HW+5x/nn0inYdfG8PrC7VlFnUY4zGqjbC1s38g2XqpQZNrm3/Il3z+EJ+A4KOLL3atCKE
	 dMZg+jZcZkQEHV6SMqfFIzV4EwvtOR0yVnv8Guw+2CoAZ+Yu1RpUG1ccB+d33WG5z0CGJ
	 dFq91rHNM3AmitYabBGRMTB3gFnifYnzZL3661rh+iD4xCBlKYBjH+qU40wsFSpTKn0Vi
	 l/iRNOtiV2R8dpLozqqRYaw20VKV5qyZH8FRMMdOGvnqcnUK2oJeXzbXYsayDm3UR5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=LYCpN87D;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796465307;
	bh=miDfgyLqD4JUdmAOFCrS+qiZYSzP0RhcvNEWri7bp2I=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XC+3LmN49gmC/HRoj3GA70JCSTlxgyW3xZj2ZMwtmSW+W1aNPL7SFf5bzGCXdBama
	 WTjMT64RvcA0pueHqPmHNo3KVapDS9xo0CAQwXtDGN15UOoOjvPOteQ52Z6nzXQgit
	 j8paKc2M8wvu3Fr4xRRBuz4hdFXA94/00FwvOk2ElQDNXvNsHgnNFROFS6qM5fDzvP
	 yWXK9oeLK1DMpp00JiHcy4yHttGgH2lMLFm+b4yepPB4gj2ObZI6AtV19ZEs0sbsbl
	 xaFfNmFtOLXDjhK8uhBO8T5DebNLc+PXLsHkctau2L8DsYRzCVfubjOAE53Rg9Qyqg
	 wA0dahCj63u4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 844F940E07;
	Sat,  5 Dec 2026 10:08:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C2BA325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0667F40E07
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3cuoloMikM44 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0CB1A40E05
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=LYCpN87D
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0CB1A40E05
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:08:24 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=LYCpN87DzVMI6gBbwJ2GorxtBaZLeOHtSH7FztZAOVbqqQPacT8jhW9CR8qMz4iUICDzoCEJLJd2cYXf2C7zK9ukptGa030KR/Qy9ZDiOPGI1zNKQT2VW/C6KfCmTeSQ75y/SJGaSYZv1KGgWt/RMR/RE9Ozgb1/HVY/xmnwlcaVmmeWSG3UbjwXbm62zSHGr2r3dErgqOPenzQ2+YaIEVon9N2ZDCNVBqf134Yimomwvez91d1Zs22e3bpDOOP5pdpNtUbIbuDr1QBDpYU/AYgQEiL38wXi3QoPMZmIefi5ih3x4jCpafLEwBJShd4JHIBzQqG3l0W1/XPGMjg9Eg==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=a9tCe89dRUsWrG3Nrmru5ssdB5vjISFfZtXwH6Ni58s=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -418852528; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 10:08:20 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmge-0000000B8Wv-085l;
 Sat, 05 Dec 2026 11:08:12 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261205091440.25844-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 10:14:40 +0100")
References: <20261205091440.25844-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 11:08:12 +0100
Message-ID: <87bj70jb03.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/hddtemp: bump version to 0.4.5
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

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/vitlav/hddtemp/blob/v0.4.5/ChangeLog
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/c98ee9cde4f3618d4c046f5fcf7d0beb8e854f71

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
