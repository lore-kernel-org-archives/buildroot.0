Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4545606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B/s2OoLy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QAPjoFNf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B08C40C45;
	Thu, 24 Dec 2026 07:42:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KvcZOZ_2wxDk; Thu, 24 Dec 2026 07:42:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 39E2240C5E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098131;
	b=b0CSTBtq4a3q+WcSqIdPj1Pp1c1lVnVQKdZSwdZBtmGoKPkSiMefStBKdHy4X9vNkHt/
	 WuBS+y+Uq9Yh7OE5QBkrvpmkz3dkobiG9r76pMB2N3owsiCMEQQ1BMVDewuIIAWkfSHOs
	 Ugy1WDhWgFnL/qb+mfJFxrbiRyteaZiLEOPx56GTV6LV/R+5hHg+e7ciU0glYBM9K5Bqg
	 ApysWx0/rqsDb8UbuZR9QkgaDkl1GPGc3hBwgYarCgrupY+/ihO5t89AoK7Uik/inrQwf
	 FzJHhmdUTBUr2ab7lLEuavOu6hMb7tm5EPtJY3Mez8M8VjFUeXc98PAMnYRyMtNiOGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jQ4AH2x8/37d1i1nNe4rmpZrSHORf5qqBJ1yhn3h7Po=;
	b=IYRqQAQY3jucGv/ARniHDcgGq1wqoroe1BW59OmlTbXOZjA0/ub1jqxvV9lz+/OVei8C
	 ItfPjjpAtx+5AmF0jDFzuv/y80k1FfL/jEuLvseKKVBEO4cgQWannpBNMuovpy0nMA2Qy
	 tls7f2A2maERLrpaVnOXP4l1/HiFgv0jIyLoJlE6Cv5iaGkXr1OW1Lk6jSRXY0lVJ+XHa
	 YsmR4Fwt8PW0zvb8GU0JGJtWq+yMDtFFQuF+J7wpVxc9fCq6fBr5xpQK4WntTL7lah4Hh
	 HVuHsyiLBi3UFJrX7U31qc2Fzvjdbx6lCXpJVFZJQRhjtxDKsucadLImVM04HXpb7NA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098131;
	bh=jQ4AH2x8/37d1i1nNe4rmpZrSHORf5qqBJ1yhn3h7Po=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B/s2OoLydH5dzEjb84nE2tYXbt+CCw52z/L29i+HR3FUWeST3qGoOpDcU74/WpZqO
	 7unrHRGx/8oLcl6Cre+0cC7NxL4VS83ov79au/NNKI9m8feDhWHy1KusoDocsjTxbI
	 8kg8PyMzzTzeniy7q4N35za9kwRCHyx0m4rUMbuCyBKjkK15QK0/eHO6x6kyoZSXs1
	 M6ceR/V1gFk6UskZfAEyQKv8iRFyotj0w4FaJ8KgjjfS+E8toAJ9ZVYFOjD+I1yRQb
	 JqZUaWD8u9eCQ71YuGhiPxpVt9F8ZoENePaueOB4MGp3fiGko3LmohmX6mQiKNfRCY
	 LN+47Ko7oJ4Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39E2240C5E;
	Thu, 24 Dec 2026 07:42:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 18DB1D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 16BF660B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBlzdLrOmZd7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EFD2060B0C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QAPjoFNf
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFD2060B0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdScxJ1x3iOfWgdSdx6jTI; Thu, 24 Dec 2026 08:42:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098123; bh=oyO+NJox5gamtDnU91hGxTeW1rtWxOfq0TdozmXzy28=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QAPjoFNf9fJyJ7fMuj63p4P3LdvTNWV3nJvbAX5q5Y7u92eA0j12FktEFlgKdRoWl
 Ttau8CiXUC7gtQnYweAMW+NWd1aVe3cAQvGUDEyfaBGvSfI7TktMeyMrKzDzn2wDju
 uePIC/dwhH7yZ1VqDuWJECLh4SpA446zkPpRPQNTJVTK9RIyYKQgEhOOqIwqtH/zez
 f/0IpyEnqnmKalj5x85nzQuSESxFjXLsVcEZ78gTtObom0sUJlH/XJCs2/xmC1rP+j
 5etEeWvZGjbB0EodEAaYDYRGWzsogRJTEdZ5KTfMIO8NJyhQNKozfy+yNMntVxVoRR
 2eE+HGMAD8YfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ricardo Martincoski <ricardo.martincoski@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230903163509.614740-4-ricardo.martincoski@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20230903163509.614740-4-ricardo.martincoski@gmail.com>
Message-ID: <179809812312.598798.13499361981218680389@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGkn9XMgcohIInTYHoitRK8NncygkNU1+8qLobacBWmuC4YRXAFvo4h/9zfMvO20MGcts2hfjIayMge81RHNEDJJ36B+CvAhzVclcLGy3Z7f6oz3fbx8
 qIcCgWrQ1E0NX+pm+X2UQr1Nh4GnIJBkbH6OxaZ1tk4Q12g5TKsQGMU9tbB6nwqGEADO4N0G3wHUcmQr0qgvK7qB7e1fGfMDJAssNmawsWLVA2VCUileeSy/
 93icrDYhsCXLk2+jiLXFB0fYve2//MsT20C6VxjX7NukTFYHauVHPQSgf9TC1GUz
Subject: Re: [Buildroot] [next v3 3/3] utils/check-package: remove
 hard-coded list from lib_config:Indent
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ricardo and James,

> +# check-package Indent_ignore-menu-indent-below

With the series rebased on master I ran the Indent check on
package/Config.in, package/Config.in.host, package/kodi/Config.in and
package/x11r7/Config.in. It processed 3739 lines without warnings. These
files each use one flag, so the multiple-flag issue in 2/3 does not
affect this change.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
