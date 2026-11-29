Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD1B606A325
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 10:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z9Y3R0Lk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=IsfI6mz4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35FC36060C;
	Sun, 29 Nov 2026 10:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mivXoRF-90z; Sun, 29 Nov 2026 10:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DBA66064C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795948181;
	b=kpA0rtXu9JBCGsh0jRM6bN/nzkUW4Ra/vwY9r/giuLPct3XC828xqSNcQn58gSodAs6x
	 CeC+jM6IWooV8VMDgHyfOZW1A/KBCZUfi0Et38Qn5KITe1IZJxN06UQC5sw6uKSMBSWuc
	 TPmp+15e0Zn5L+wmII5qMwRb7A667HlA/YCQxbdNXuRLWsLAqj58dbBr0p3b1ff18QnXp
	 HNGNT8BaLTF2DKtv+DjajXa5g2HgtoIxfALp86f10ppnS8LoP39DI2Ol92QLR4SddpayE
	 8RerhXg5NXVvCm4YgSKDENUo0h7VWKmP8mYPDWK3HrKj8N+zZ6T9nf2zrIUX4ff4wSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795948181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8bl3zRe2pVBlE7seSSVOjhWCjtyaYrI6j/X1A/pkHuU=;
	b=HBsdRr62V4UsVuxtfdv4fBGUkf+aCqBUIqFKwYBrXyIyMxq3TvhSd9muZ2hpL56XbYnP
	 ZRcyKKr6o10+D/Ta9awNCTLOmxZcTLqm5nnJGfLhKBSrGK29iTc0qn6FffLrzPeGyKvmo
	 uhC0LSKNnhXJbqGrxKuHEfT/KNloM7ohDUx4/LlH1JzpGc4XBu5eXjfMnWE8lyfnyALAw
	 BX4Y/5lZVi7w18fjoEqnTbwjpA4o0lKC6Nqts3Kg6qpQuDM6XYNJkAnax+zyUMzv67IoV
	 rBAXrJaIzL8Qn503k44+xGSQrvpi81THUEzo9lIwgecBItw81+X/LRY/Oc7y40TIhSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795948181;
	bh=8bl3zRe2pVBlE7seSSVOjhWCjtyaYrI6j/X1A/pkHuU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z9Y3R0Lk8T4DQfpz2zLBcCZy9sthtep9EioOZ0RXxeClgUQIhqceOBC0TFLyZVTia
	 HiXphMFegUV7QfCFOITCrz/6C/E/sq17K/YcwhB3Znl1pjb0h61FqJRTKGRMX76a36
	 dF6sipa2Pq9ite8nDIFcdUF9L1Ev7w73MzJ92H954ha7eFZBWpr9fwznMdGDEfyrYW
	 8HevHZZ2E6QzhHpx4QfP6mA5W1OVKKMf6aYklaTksT6RT9a0akxM4Cf4LtM1YnbNIQ
	 WpcQrjIARz2K/4pwdvsO43NtBIOJXyY/l793jthUBJnPSymtav1O4G65Tzj0BA561Q
	 pAU+7bUDpKGDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DBA66064C;
	Sun, 29 Nov 2026 10:29:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D4E33C0
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:29:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2330A400BC
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:29:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5SbKCBFXdQKw for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 10:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9B90F40086
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=IsfI6mz4
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9B90F40086
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:29:37 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=IsfI6mz49Haf+RQo804aStsGgnWRuSYFR9HWv6HBOANYEqfVWP1DUrfECxung/7018TQIDlnbmKdzlMSJHsk7Xmu7tlftklZ4DiIQe5Xn4oawaIRSmSxHcKA+SUHLw5b7JDIDFSHuDAkSr32wfFC+87PUYil5cSS+TEzV1RXd/MNpB72dpBJNK3gHaFQcHUg/RW8e2vQ5WaTeQ1BCGX4Neqmm42Nfe2nk3SLvFhiv1ltNuRsrMhDsT5ewYNvSoltewNjTuPU1ZtF2c78qCSWRosFB4I/oMBUrgUr6yAhH39SiibxAWO+RqK4c+g2X5fpk4xZarGewYJy7LeRF+ISEA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=6WCd1Nxe+YeqqCjPhQczmJDPN62pDJN/wKj09f89hBM=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1630103420; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 10:29:34 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXcA1-00000001a1c-0Azj;
 Sun, 29 Nov 2026 11:29:33 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261112191317.101718-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Thu, 12 Nov 2026 20:13:16 +0100")
References: <20261112191317.101718-1-bernd@kuhls.net>
Date: Sun, 29 Nov 2026 11:29:33 +0100
Message-ID: <87cxro7wxe.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/kodi-pvr-hts: bump version to
 22.9.7-Piers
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/kodi-pvr/pvr.hts/releases/tag/22.9.7-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed to master given the fixes, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
