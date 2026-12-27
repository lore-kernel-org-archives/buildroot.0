Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FA0606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZKpgkIwQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE544605E9;
	Sun, 27 Dec 2026 22:33:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6RgdS8tT4D0z; Sun, 27 Dec 2026 22:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD9BD605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798410780;
	b=EHM4r0N6NSdp1kCPJxEDVVetLbWLamN0v02BFJvQVSAz3j5EZIgt6kgYdfwSP++oTBJC
	 3v8DwOD4vTagfpGswv9xjA78/Dt3YpjIJ3oF3AX4hQkgt+xl9SSyREuG5DHJMRegGNIzn
	 dsuZV/ylVANQ4ybbqgy4YEWH6wClYdKojcrQcNo7IbajYcSPnPNV9THYHAHXL4Cl25qv9
	 nuj9kzbdYsRwqhVT7krMoKuTkEPPzsc4EuCaOZlHBKz3oDkfV8mcO/flPZYX+Zan1+kQI
	 PgYOlirV2xUgSRQQe0zLU41/rWjbx7EHQhRqHmvr+2rS79WTktpf2NGXQ3055UKfUcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798410780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+u7lDfVGToy2IhUs8Qdq/fRXjDQuzkRo0YKMixB7htM=;
	b=cr9GJiDM+tXSTrUUkl31W/XpcEpgZI0k6HYLSKrYH4a6lWtjBlmXewWbfmQHau9vpTD5
	 a18vv8jK75X8LijSrkMKrxr1O8BwibPaitly+qjXHkdVJlkIADIfy4Jj+Ahg0FCyNTZe5
	 vHhXpkocnQObgnNTw7N1mqT8XB55atqtmibW+h65wQS7n5J+0lPswSRFrwuzjG1Q4XdXT
	 z6w87P1+R2KbFn7AdDp2h/ednkclEETCvcVQJciJtenyywNDu5QNrd/bgfe1HeRyGYi6t
	 jJYiUg5mtOhP6eVa8ZzeVDp6Vc+s4Ek3Az5v9xhg/pjJftfOorDb3tOr99J0Z0vHvRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798410779;
	bh=+u7lDfVGToy2IhUs8Qdq/fRXjDQuzkRo0YKMixB7htM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZKpgkIwQtMSEsHESttmKS4pgt3NUrjI6NnHebVCFUc1Cor/lGY8gV8UaDPFjGVQEP
	 A8DDKm6LfxhExt4GLHAcT9JCzKzorJc62WBvNosst1y8P4jjeCvDByBEOypVajUuS8
	 IzhzvRSRnQgRNHBznsrns14qvXMzNVKDAeaAP9N+6/0d0TPjUDzsFFfERzRoouGyHt
	 jj5Rp1QR83W8VD+446tk6M9akr1dAgALKkYtqev0++GVYmzUuHS+FIvMFdiuJG6W95
	 VdvuhSXNVoSFICA1ZOgfyJY2QjcegwNz16XhLt29Fy3/pOrYiGoCOe9Db8p4bJXgBK
	 yqmNTFd1vpMfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD9BD605F4;
	Sun, 27 Dec 2026 22:32:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CB727A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD39A400AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wG0SsbdPMXKh for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 474AB40060
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 474AB40060
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 969371A1C66;
 Sun, 27 Dec 2026 22:32:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6BEB3604C9;
 Sun, 27 Dec 2026 22:32:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4B21811550051; Sun, 27 Dec 2026 23:32:50 +0100 (CET)
Date: Sun, 27 Dec 2026 23:32:49 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Cherniaev Andrei <dungeonlords789@naver.com>, buildroot@buildroot.org, 
 Adam Duskett <adam.duskett@amarulasolutions.com>,
 Adam Duskett <Aduskett@gmail.com>
Message-ID: <azGR_caTiHBvOmD-@windsurf>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
 <20261227144116.80740-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227144116.80740-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from
 buildroot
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

On Sun, Dec 27, 2026 at 03:41:16PM +0100, Angelo Compagnucci wrote:

> Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261215022635.3586265-1-dungeonlords789@naver.com/

Thanks for the review, I've updated the status of the patch as
proposed.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
