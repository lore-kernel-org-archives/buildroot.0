Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054F2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cg7qaDVp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC12D40B3C;
	Thu, 24 Dec 2026 14:32:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lmu-37Ep_X5b; Thu, 24 Dec 2026 14:32:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8BC640B3F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798122729;
	b=R0jyS39ZR5Xm4+n+hA08M6eiFh5MszeXMOWqHfL1buqao9yiazHPZ5ZnZP93aliQjmqJ
	 2zcScupazqtkSdhmlDFvJy3RSpcfWR+4sPxifvSo6dWSu+4YQ6GFqet7wgqsRV5GCaCo/
	 uc20XkoMPskOsiHFFnjNTE8RPbmK7UPpY2fMiSpiiYs4KTvw9cEyg/snGPA3xDiBDpad7
	 X9gOyEpxkJX3Iv32fkEtCVVCCYsGV0/lW4EEujKT1Loj4BvvHMvSEyV8jdPfJ/5n1bIw6
	 0oUbxECWp0u5HqXXnGmpnJ0KGxi2pQHr4yvcT+V91rkgZaW2zveSuKlso48ZEj1n69g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798122729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6qf4/YY6d+oqYwW0d/EUVCQsmyMkFq93HmqyNwxLuII=;
	b=L6EmP1e1NPNq+++N0eB97E9J907vHkhvnKsAKxKNVQ8prTzV0nTL1fvdHdWQV717+EOK
	 5vr8t1b63MhGpGNz2VXk7I0gq/easc+sP95SDQCnFClDluEQ1p75ulYOFqXCinyUQY0OQ
	 ItM+Be+7VROkud2AN6JyFT04wJ7wIeKehhiRT/WY6BZUmEl8LE3PQt9oV9O2raWIbX3cW
	 bgzIN//ol0s46t6KRiVaiC+1Kj4QdBdWQaeEy+KWA8eZ0UxuEoBknwwB8GiwxfFIYW59l
	 a9Vb1yXjchZQ/vSI3KKW0Z9GPgP+fkmY8UyS8ItF1mlCADT07ZpCbrl/5ivzgeU+x/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798122729;
	bh=6qf4/YY6d+oqYwW0d/EUVCQsmyMkFq93HmqyNwxLuII=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cg7qaDVpSjybE8ZqoUXfyFGqnAd1Uk8IASFtcSxtITnfcnYeUYjd+2bz9VhwjJD74
	 k5fJ+HU+Xi00EJs4Y+yHXsPJ9+YQuuueEk/jaE1TxEv/FRL1Y4pPilo2susZgIHYrc
	 9lg/6aq2BluwPNc9xnWpsknUzujbcwc2FsN2ta+8VVwLXblXERj6a8GEVbuu1qO3jf
	 pbHDZJIThYyfYbelABb6uQA4lXRYlJSt/KjqQIiQTbgniOhqAdGuOpU0Rk+CdL40KC
	 IkaoldyIV00/4o/XZdsgbvY/ub8nmYbe25iybs81CWSZzDDBFdatbNweXg73ZqZa6h
	 ljw8/AeZXgkSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8BC640B3F;
	Thu, 24 Dec 2026 14:32:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23E48389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:32:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0A05F606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:32:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xuBpEI6XBbU1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:32:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E3CAF606A2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E3CAF606A2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:32:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 676E84E41A91
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:32:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CBD8B604ED;
 Thu, 24 Dec 2026 14:32:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E4ECF102F1ED1; Thu, 24 Dec 2026 15:31:59 +0100 (CET)
Date: Thu, 24 Dec 2026 15:31:56 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <ay0sVaNH5zP6PAvh@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <42bbf060452848cd044e62a74d3fe8115bb3a936.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <42bbf060452848cd044e62a74d3fe8115bb3a936.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/10] package/crun: fix build with
 argp-standalone and NLS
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:54:54AM +0100, Giulio Benetti wrote:
> With NLS enabled on uClibc, libargp.a references libintl_dgettext. The
> configure check for argp_parse links with -largp alone, so it fails and
> reports that argp is missing.
> 
> Since configure clears LIBS before the check, supply the result of
> AC_SEARCH_LIBS with the NLS libraries after -largp.

This explanation is wrong. Indeed it clears LIBS, but that's pointless
because we did not assign any value to LIBS in the first place (as far
as I can see). So the problem is not that it clears LIBS, but it is
that it tests with -largp, libargp.a uses libintl symbols, but is a
static library, so there is no way for the thing to know that there is
an indirect dependency on libintl, and the only way to solve that is
to pass -largp -lintl.

>  ifeq ($(BR2_PACKAGE_ARGP_STANDALONE),y)
>  CRUN_DEPENDENCIES += argp-standalone
> +# configure clears LIBS before checking for argp_parse. With NLS enabled,
> +# the static libargp also needs libintl.
> +ifeq ($(BR2_SYSTEM_ENABLE_NLS),y)
> +CRUN_CONF_ENV += ac_cv_search_argp_parse="-largp $(TARGET_NLS_LIBS)"

You can drop the ifeq ($(BR2_SYSTEM_ENABLE_NLS),y) condition, since
TARGET_NLS_LIBS is empty when !BR2_SYSTEM_ENABLE_NLS.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
