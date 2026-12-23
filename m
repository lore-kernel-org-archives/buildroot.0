Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDA1606A337
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxKL37P5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA9B980F3C;
	Wed, 23 Dec 2026 12:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5JhhkMCh0HTV; Wed, 23 Dec 2026 12:20:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A8AF80F5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798028451;
	b=h54z5H3Le3tdfzdZfI+5MPWKEmPVzwdl5g8qm0aWHMCc4gwiqEEeBpz2nM341anjgjOi
	 nlBJ9rz+xX6l1/SfliAStgcDFA0QPOF4M2pP875FgyQT+p7ZGW4Jdy8kVebvhpyBpTvyN
	 wXz87FApdc+YgBLtxT/aBQiXxTb7uQPMDqV+b5W6vHWxRXOaRcfE7v91JyUZgJZ4nWVix
	 YrK/MbZhrUc8fEff2RGRN33aRSyRg+ug8F2y6X29kh0Vlk2hEJioID/jjHus20SWC7aTr
	 HvRNJG5UUlkqOHFxd5x90dh65rQZTeVTtJymgFPhQ0cMHbGgHm0uSLZJG8PpHxb3wAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798028451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FTc6+4XJOfD6XROt0d2vBTJHylPVLdHXAiwK6zihXrs=;
	b=G7R9qdxWqaAwiS/Y/WVFuICidIztZRCVJ/s5CrZp2sXJiPQ7nmAlrEnTVWRlXErPqygr
	 wUFcAKSsFiGvKn31SK8kQKRZIBeJCPEwnqraxuSI2XvHBNco7gn132JzeNrazcvfRbxDd
	 Vk6SuLgB/QvL8LkAkzsWW8pnnFOPWB7hwH1q/lzeB1WjMU0+p0tdguATH2B6bDbeLNduw
	 is2nuSh9tG0lxMqjhgvV3968/wy2nVBuOsqSdAb7eRKAc6drGJ9ISFvkFq9UpAvVFE6u4
	 Sj8Z3P6hhCtz6CE9lsgLhjSYb5Qq1gXunZJVWQuS8qYqcXGpUPI/E1hRw64ajDRzpfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798028451;
	bh=FTc6+4XJOfD6XROt0d2vBTJHylPVLdHXAiwK6zihXrs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=PxKL37P5BeNuruLtQbyMlxhG/jOTcShwZFYQQIB6KEOE5oVW1ku62CDysqnLLaVKD
	 HKH+Nkbc2Qx7XmG4m//ujx09AvPW0MWx9VpTCWH05zlfLvUJcjUBC1jdHhwPvs1ma3
	 kujZ4+vVXhkWu/3JLvorY0dE2DouQcmvpsp+IKSH9v3VjcywvdtptLufd9H/fka4h4
	 xj3LqIPZ9X38kzz53o9JECyhRcIERRJCrG/2JHHliw1plB8swELrLy/W5nUT/Qi9Gd
	 yTKo/vkC+6yhuhv1GZQF9wLgtis5utF/nzq9qRVl76TCsto07XVangJxMlF0+Nn8PA
	 9upPGDY7EGHmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A8AF80F5E;
	Wed, 23 Dec 2026 12:20:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C5934330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AB70380F3C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 784cIORsjf7T for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C4DB80F51
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C4DB80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:20:47 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id 90E8A31E0556;
 Wed, 23 Dec 2026 13:20:44 +0100 (CET)
Date: Wed, 23 Dec 2026 13:20:43 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ayu8mzL-27xCV9hy@waldemar-brodkorb.de>
Mail-Followup-To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 wbx@openadk.org, buildroot@buildroot.org
References: <aYM5FlILmzX3apKt@waldemar-brodkorb.de>
 <179796563092.3605261.7594158940672167853@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179796563092.3605261.7594158940672167853@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH v3 4/5] package/firefox: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,
Giulio Benetti wrote,

> Hi Waldemar,
> 
> > +	select BR2_PACKAGE_DBUS_GLIB
> 
> I enabled firefox on its own with X.org and Mesa GLX on x86-64 glibc.
> olddefconfig set BR2_LEGACY=y. Commit 1661298bbe removed dbus-glib and
> the remaining symbol is in Config.in.legacy. The build stops in
> Makefile.legacy.
> 
> > +	dbus-glib \
> 
> Please check whether the current ESR still needs dbus-glib and update
> both the Kconfig select and the make dependency. The recipe should also
> explicitly depend on host-python3 for the Python modules selected in
> Config.in.
> 
> > +Signed-Off-By: Waldemar Brodkorb <wbx@openadk.org>
> 
> Please use Signed-off-by here. check-package also flagged the
> indentation in firefox.mk at line 42.

Thanks for the review, but I believe no of the current BR
maintainers have interest in this packages.
So I am not sure I will update this without any maintainer showing
interest.

best regards
 Waldemar
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
