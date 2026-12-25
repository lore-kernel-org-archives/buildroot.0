Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6555D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g6KDw+dC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3451B40680;
	Fri, 25 Dec 2026 21:04:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YceXZSwFWB-m; Fri, 25 Dec 2026 21:04:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 72ADE40689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798232691;
	b=Oz3/Ra0d2+qCxfkGHugsinPh4TXv+PgkjO9lZMHSkLNGHOkK7Zyt6VHfWSm0TC4odbOi
	 bJqGG6P/cJT2VfIM5An794nW6UMNNj9hQdKuPzPZ6OUSZq2TLwNNxqZKHCR9dQMI8M/Dx
	 DdsSPOpIKdi6ABfnkrBoYZRwYX9kiSZW9GmJh2JERSXiCOggmd75rpsD1VnMMG+LmHMAq
	 PGU5JrbdPBbwp41Dy0R0Vd9t1397wp8sP6epvrjAmZSRGVVS56bzFijH22GFPJ6BkwqRj
	 SFLgjj+De3YSghvScf/PBMjZupMybygW+1FGARqY6rRLd1s0LXGiUo75vhFTxl2eVWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798232691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nx9kOdMSo49J2MnVFtYszhb7c81KDPJrS6bBQIsirLs=;
	b=QrTONT122t0+N0bIQpGEew9be3FVscekpLhSdMhecjYJdT/1FmDrFbdxvXFPgW+Tg+hz
	 pHedlvix99waHNGiRDtBCHwS/tN6Bw7vOt8dLfNkqNkJmvco3uTIqSK/Vc7Haj2xEq8H7
	 akHHHwqhtgjjHrnSd7ZJt1NXkhcS8xLx1J91RLGdaBQ+f+11HrqSJl+fmWu9ZDqe+hxMz
	 /MyXnpecOvkqEawopXf/RHmjhRYtCZ84LRMQrZcdXlAxD57a9q6HuIfuxr7JII2vECTqz
	 WcvkWiahuGeckKQ0J5BoKh/TVQR0RQh9WG/O4Cb1QjAKjBYJYsrTU8EtLIQcQ/SCHyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798232691;
	bh=nx9kOdMSo49J2MnVFtYszhb7c81KDPJrS6bBQIsirLs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=g6KDw+dCnucbktVal/UQKlniqbh6Xeb3puF0hklzM8t9KDjqUGeolpyGKk9Xko/BK
	 f/VQRLYtnOa1zLA3AvSSqbGh7FmWLX58Vekp6TRJ56XUH8SyYh4trz2fh/QWPvDAX8
	 0dKQdPjFgEUsvWvwrNHU5/RLmciXA1V+ZinXUuAQOxHcike5ul5hI62F0IayD0uMV8
	 p6rblCInXAmeRW2+PvXgf+ZWlunWVhB/mN1Xh/v7E4Jq+QA9kcNmC4gX9jtEL+yiFC
	 UxH2RY/NqmIKS3R36mLqwEMvWScfLjLZ4qNQ9PCKGuvCoFmUM2HPnO9oIWgEeKUGCA
	 iSFD6zHUrpweQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72ADE40689;
	Fri, 25 Dec 2026 21:04:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 41BF73A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:04:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3EF2E400E9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:04:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAZi9H_o-ufO for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:04:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 077A540042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 077A540042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:04:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3F26FC0D63A;
 Fri, 25 Dec 2026 21:04:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 10D65602EC;
 Fri, 25 Dec 2026 21:04:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E1F0611550051; Fri, 25 Dec 2026 22:04:43 +0100 (CET)
Date: Fri, 25 Dec 2026 22:04:42 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 Bernd Kuhls <bernd@kuhls.net>, Julien Olivain <ju.o@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay7aYTZy3CmfjzIQ@windsurf>
References: <20261210151022.2419640-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151022.2419640-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/libraqm: new package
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:10:21PM +0100, Angelo Compagnucci wrote:
> Raqm is a library for complex text layout: bidirectional text,
> shaping and script itemization. It uses FriBiDi, HarfBuzz and
> FreeType.
> 
> python-matplotlib needs it since version 3.11, for text layout.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Thanks a lot, series applied!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
