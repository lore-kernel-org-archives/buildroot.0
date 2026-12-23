Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC39606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BrRbtKs7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WLoVXZF3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E54E040C59;
	Wed, 23 Dec 2026 22:59:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LPAPKdSnGaHo; Wed, 23 Dec 2026 22:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1986440C81
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066752;
	b=LBWPyHirgkJyMSR2iRRhMREP4+BIZS/tXJRQWX8KXeyb3uLW5yY/JDziMIi7mJNUWSdK
	 A1H5SO4HYwYaItc/6vPh2dBWdblJBZHtD/UVCq9K6DHLRhOn+6eQagcctAWaikX+sxt66
	 4qVc8m1FLmr1pf9GskuQDTT+9QG8UZy28rWIKfN/4YZHJfGroDK1ie/w1fYcNBgNiOVNR
	 qhPjKQe39315wkRNIg8XlDwtBBEdhaynpcOR0xJKvQj99uXKtpYklM7TazeSVMCAYpJmE
	 N4amwBd2RVI6kJq+daqv0osD4/YW2b/WgSicIjbaZyXtSw3Dqwjyf9rcrTjG1iifprQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=619RBnaDRvapGp67pxC0eMVQrjR6jbDYbQnirATEw20=;
	b=LzvU1L9xlGNZosu4z5vp5xKJ+H3EubLdAAxllLfbZOpSMSwlTs4p1PytAGmaMRQRP49q
	 VLX3Rprpo1uPRkm03JD5OJcxrP8x5eAD2mADe6DRF5S5+60dM8Gx+eU3GkotfrqOB81nZ
	 yBAq/l2W619gSC3/KDlG13qk78Km7tw1AfeMcdlPsUe1q9Qsfius9jKeNOhAxKIpc9E1y
	 hthZ/7QQSK9JBup1nrA+aedijIAt0mXdz+Xg/DsNAQUMBqbPE1EajIaBupe2DwqX+mW+S
	 thtjq4kE1rrsFqhanYpVuS++kiXjravuq9mrlxwUIjJi0H7pQKJewGQkCaaVFKFT6JQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WLoVXZF3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066752;
	bh=619RBnaDRvapGp67pxC0eMVQrjR6jbDYbQnirATEw20=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BrRbtKs7ZI4FB1q546PiG8BCLOSmV8NtOCrGuqJd6kHaWd2rDVa8xLoj9ALcWwwck
	 G4Gae3XNzUcjDcP6ANDZyPMybI9lle202hFnrf0I0vtU9iNuD/MBiioeyJaE28xqwW
	 hPz5Qqhk/8N2OkNhxJNYdzg0KUYIWqQdGQf7JWjFHURC90BhDj8eVbSvWFl/2GlhTx
	 x4Cu4w7lQ9GxaCwLLmjhkjqnD5PUDVioMR9PlTMpRncnVx3vcOuMgkDtheauWs/vHS
	 cAmIxlicmdMzszVuPxcM+COJe7tGBZ4WXrLQCMRj6fkEKkCH58YgoBBU+ZlhAf9nTU
	 Rn0Exk6CfYc0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1986440C81;
	Wed, 23 Dec 2026 22:59:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B59CB6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B315640597
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X8iKSPkKzxoE for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A3418404F4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WLoVXZF3
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A3418404F4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIXxSi0TFSE1gVIYxPwmX; Wed, 23 Dec 2026 23:59:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066746; bh=opVmVUE0HCAm3xJHfUIqYB4l8k3CUdet74maPhs0a5E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WLoVXZF333+ggWnjGmWlu52mx2cnz2DZybi/QR5PykovD4PiSbu/0cBIURdPjfZDu
 X7y0hDbapM72lSFS0WX+Vxf51Btt++y3ZjPuDF3ZYpEJ2dMWUg6fePylzXr6Ol0kUF
 yAmLR3rq5FD9lJKLd+uNx8i4D+/bagdyL1lb5BDRin4U8aT0dVmJafBCyO1NZeQvXi
 mlM7LMFsB2TGTZjuO5EgGB7sn2/K6iJHkliMGWMLSxegMwK3lh/yarHgYFye59Fzir
 0mCfr6+2nPlVpXq1rER9f2TvJ9ezGirH9b/h/OezwHXvW78JE5DDO78+7Oyxy1D/hv
 snYYfQZ6Bk0/g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250514022327.583983-1-james.hilliard1@gmail.com>
References: <20250514022327.583983-1-james.hilliard1@gmail.com>
Message-ID: <179806674627.962175.12246915208475021500@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEQF6vIcZiNdEaTWEH4n7jGiUjYNHWLSUfsHCNdtXygy+lmXDqlNlwiaMfPKbkxk/4x9kwYrgfVxhg2VLyT0zz1ZYtPEs0lMOcClTye6LJUpkL747q2q
 x36YwfBqzpsoJ8Ah8igPg/wm6tqTQ0M4PPN8RiQqjKeDDRgsIGQsRfAuJSb4/4iTsOftW+uygBZwMyztzePzmBZIV7TY4f8EBZ15WcmD+sEwkDcgLWTz78yI
 mRFggA/1BGgbszkdGuB7ZwOroyrM63TR2O4D9YNMS6Y=
Subject: Re: [Buildroot] [PATCH 1/1] package/shadowsocks-libev: bump to
 version v3.3.5-53-g9afa3cacf947f910be46b69fc5a7a1fdd02fd5e6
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +SHADOWSOCKS_LIBEV_VERSION = v3.3.5-53-g9afa3cacf947f910be46b69fc5a7a1fdd02fd5e6
> +SHADOWSOCKS_LIBEV_SITE = https://github.com/shadowsocks/shadowsocks-libev
> +SHADOWSOCKS_LIBEV_SITE_METHOD = git

Master has moved to v3.3.6 in 20a87376c7 and switched to shadowsocks-c
in 0522d9af89. The patches this submission removes are also gone. I
suggest marking this older snapshot update Superseded.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
