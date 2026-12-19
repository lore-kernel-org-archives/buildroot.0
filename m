Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E75606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KaKEkkVw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E235560648;
	Sat, 19 Dec 2026 12:00:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jb5NGggXL5ce; Sat, 19 Dec 2026 12:00:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15A9E60659
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797681658;
	b=h0CDXSzgEvLmNYtR3aZAWwhwiBUfHsmKycAkajN38UkyHFIb07rGpIaSVBcBvbhTCint
	 923SiuApDv5HD9DolhZPvC+5sb0ZrZvoch1jllUo0M9HRbFsxjOVM3RjXd8kObPq5jmoK
	 tnwtJHDAzEbKSh6dulgZpwMlWDD6/lMrxhwTRZBYzzllT8pa5uat7UvXVdYRJTmfiRIGX
	 tXSWYYvqJQ4cwYt7j4cg3h/QFz1H+TIlf2NFuOV5N+RRpbpPPr7RegBe5Vp7ztiRkbAXU
	 0+ZmGTjEVBaWz57Stj/bp4XbpsA8ueLBgbv/eu9iVlkR3Izin79p55U1sIKKIaclGsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=g4Vbi2PFVJmlcLUEft9+qKhmXd9RE67NsFFn0ZA0hHg=;
	b=kP0K8mvT0pWwiL4g3LiLViOjwah+5ILdRNTI5h7/fzKDdGzhLzCR6DEjlq3uj0r6P4QA
	 BOf9ouBmp5r+oarVM7wRkrAgjs6Gv283ZYJO/Wz17BpYJJh06ims8UH5ePSdsw6hFke9a
	 z8TgKwq3HHjwUZjXbBFqTOLsHnWTcP84jmwADMetjD9JQChFcDx7d2dcgMT66PhEwxc3t
	 XIJXPfMJ9piPz2VFt3XfefSyy75JrfFh3G84lajzTEPfZu34a6o4FEygBYD4p76PCC7i2
	 O7u6z5IafDBkwsaRRuIDlKdt+5uWCC05J6VeqR94yxXJRYx9Pt0IFm5KnuN35LxOluw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797681658;
	bh=g4Vbi2PFVJmlcLUEft9+qKhmXd9RE67NsFFn0ZA0hHg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KaKEkkVwyQW38R2pnseCZVf31dFuB6ayOTc/hZHagsIqUPKM9ocRV35zdBU1Ym/xq
	 vLqn5GQ92ww1M5vDy3ROJMJYNqjkgN/Y2Yq1RM4rQoFRiHODh/pMJOzF40QXp0K+Tf
	 BGWNtFFA+NUsgJSzNoITbB4SUv9RVFNj86fUk0j8FyfjnSKJodnl6LBUHfdFQv7/75
	 R7ES6CQQipGQBlBV7rKOq5ubLIkMyIxVomX16IrP57noMYXDjM7XxfhuqCps6nL3fy
	 CKc+WwYZky5JX9MRoZF4gQ/DkUrFO/HuNhrt9eQjOmLYKjqd4FL/ZDh8ndPuYHSukT
	 nrSXbMQDo7GTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15A9E60659;
	Sat, 19 Dec 2026 12:00:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8047BD3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:00:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 715D0821EC
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:00:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjO2P51J37uL for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:00:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5E77821D0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D5E77821D0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:00:55 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id B9CC919F57B;
 Sat, 19 Dec 2026 13:00:51 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 13:00:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 13:00:51 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20261218204742.1263386-1-bernd@kuhls.net>
References: <20261218204742.1263386-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <4e9a803d1623323231a2d418e20b2f54@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/php: security bump version to
 8.5.14
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 21:47, Bernd Kuhls wrote:
> https://news-web.php.net/php.announce/521
> https://www.php.net/ChangeLog-8.php#8.5.14
> https://github.com/php/php-src/blob/php-8.5.14/NEWS
> 
> Fixes CVE-2026-151113, CVE-2026-150630, CVE-2026-150739,
> CVE-2026-151070, CVE-2026-151083, CVE-2026-150690, CVE-2026-150691,
> CVE-2026-151055, CVE-2026-151056, CVE-2026-150728, CVE-2026-128988,
> CVE-2026-150185 & CVE-2024-8928.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
