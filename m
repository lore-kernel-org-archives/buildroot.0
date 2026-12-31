Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5A4606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VDwQ+F+v;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org header.a=rsa-sha256 header.s=ciao2026 header.b=FYIHIwV5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 329746078F;
	Thu, 31 Dec 2026 13:25:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQ_5hIdtXm5l; Thu, 31 Dec 2026 13:25:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5746D6064F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798723515;
	b=BmpIqykN2A7K8jbQSsnpzJmI5U6WtLUrYCSmvV3zuBpcqiG4uE2dmGsumAUKJw7Q2WEK
	 zlA2mTp+/Cj2hBn93575VXBAdSy7J9iL+PCsoiKBYxRglZm4GqXCJ1Bk1oH7/D4Q3120U
	 v+P0s3m45egYPPrr+0vkdgePA63HEKTXb32vL4FyYyi5tt0L34OUq2z7SEBfixxY2qHQU
	 P9yyJSCXxaDHteFb6LvYBrf5SnS/EaKONanF07tI/FEDSuvo6lAmB4U4KGqlGCBAxPFI5
	 hwynLdwEAaJqzLT2JGmzdkSIlK1Aw+tjhDmBFEQEQlJfU3LgpKsh83wW5jpomnYDHGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798723515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-Injected-Via-Gmane:To:From:Date:Message-ID:
	 References:MIME-Version:User-Agent:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vBwq8gWfnGaqfe6X/UXJNzPnfvzcRc35PmQfzTVCtbE=;
	b=V3QVjhQdJ+zXGdtvOeDsuCNo6EBwWNkpwjxQfh1cPkt34MFBasOw60ZjRB/S3mA7cI8c
	 WCfAs7JORWBVEqy0OwcYklAsfQ/Okh1Do+biazGJAblNTWNROAz1B22tPF62asp9NGpIk
	 4IQRHEm/T/ndZyyNB0JpXHzOFHTBUOC9k4KjXCmLcb+uc9vE++pQNV7U19sM0+Gu24j+y
	 NELJdnZw0Utic87KWgmvgEXMqKQ957wne6Oaem36zk9Drx5XVl/XiD2nOqX1J8AvZtt5y
	 LB0Xj1jEuYQybdUDn0rWUN48Nb4txC+rr7rpP2IADT6cqaoPAnTvxmd4YtSu5LwRQdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798723515;
	bh=vBwq8gWfnGaqfe6X/UXJNzPnfvzcRc35PmQfzTVCtbE=;
	h=To:From:Date:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From;
	b=VDwQ+F+vOXeagxuLGRjtGE1OrKpz/9umtLU/tlUhlm5JDbjcBTb1krojA9iwDfg/0
	 +3avFCsYnac6jy6KQNMPb2zAwoL6nwMPwtTZ+Egd2cuSjY2f8i29C8VABnpmfSgU9K
	 +9nm41Ue0uYBLg9RmD3CpsGa8ytIgLDHehoUDs4gIyuckGra8ETHYZ2EHUWvDJFH4/
	 h81pXeIp6kXSL8iu1e0CBP3KpqXMbhmuszCfDQ/t52GJHs5LYgiL2unH8qi+W+kRyp
	 KuJK901I4FhUEBqreKqQaGddnh4sKr04Ldc2FuZD9HYuc5SOqg4/IjEgeyoo6iqsY9
	 GOii5lTqBSImA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5746D6064F;
	Thu, 31 Dec 2026 13:25:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 306323C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:25:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 15EC84062C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zdlR7183T2TJ for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9506B405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=49.12.148.96
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=49.12.148.96;
 helo=ciao.gmane.io; envelope-from=gclub-buildroot@m.gmane-mx.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org
 header.a=rsa-sha256 header.s=ciao2026 header.b=FYIHIwV5
Received: from ciao.gmane.io (ciao.gmane.io [49.12.148.96])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9506B405FB
 for <buildroot@uclibc.org>; Thu, 31 Dec 2026 13:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=m.gmane-mx.org; s=ciao2026; h=Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:Message-ID:Date:Subject:From:To:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oeZEhU3vLlsqQWHmRmujN8gDCZwS5Kh+PnL6Plu9V48=; b=FYIHIwV5Prj8EHiEXZLdnr+IVq
 IWgsnpEpPsxKr9hxYORueBZ2upI7X+u5TgxByZaQwVo28ALjS3MZ2BX//pd0FChToc9t2sP5lYSDV
 X8a3zECNjYQRVqTZ4guITg+yhwRrJaZ6T+pVucNGIFQ45RNdocQGY5rLdTeBE/Rsnk1GW3mZ8CnLS
 vFr2g7DOBp4AOTq42ea3Tr1P6+7AmW/UZYUUwZrEFfYrOKIJ/7R+6SCiD4Tr0fv8Dg+FPzKZvWZ78
 mmK8Dwkr4McWKXvZYBVsdodZ2NKy6pl9/KsaBW9YWcOBtFOwNJ5kVSe2/PDFB/NhIvfm4TjTRQCQk
 +eGsFgQQ==;
Received: from list by ciao.gmane.io with local (Exim 4.98.2)
 (envelope-from <gclub-buildroot@m.gmane-mx.org>)
 id 1xjG9S-00000001E4q-0f3C for buildroot@uclibc.org;
 Thu, 31 Dec 2026 14:25:06 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: buildroot@uclibc.org
From: Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 31 Dec 2026 14:24:26 +0100
Message-ID: <pan$c9829$83f907f9$cc8aebde$228d6185@ID-313208.user.individual.net>
References: <20261231130348.50881-1-thomas.petazzoni__10022.8791403183$1798722251$gmane$org@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Pan/0.162 (Pokrosvk)
Subject: Re: [Buildroot] [PATCH] package/libmad: fix build without C++
 toolchain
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Thu, 31 Dec 2026 14:03:47 +0100 schrieb Thomas Petazzoni via buildroot:

> Note: the upstream status is pending because I registered on Codeberg...
> but I'm still waiting on receiving the verification e-mail. Maybe
> someone who has a Codeberg account already active can open the PR for
> me?

Hi Thomas,

done: https://codeberg.org/tenacityteam/libmad/pulls/49

Regards, Bernd

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
