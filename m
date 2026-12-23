Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5795606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XShcRnpu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=J47/6hHY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A3E440B07;
	Wed, 23 Dec 2026 08:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ug-ymmi-cXX7; Wed, 23 Dec 2026 08:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 497CE40AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016091;
	b=R1pOvmQD32euT1lphqkZCzpGxko3d229jgvBwgKUZtOIS7dhMn+2WuXJ6m6xcUIvjguR
	 8l6ntfXBz140qc02mDRM6XVS3PJg2FiZ2Yc0UH5EYijSs/xi/UI10ZGl/FdnXfi+cLhOl
	 bi4Pgfw0csHN6VDWYT0JxDOYMhgsEjSUSorDrnmL9W43xt+NbQNUCJgwJ5al1Ot4kc3/v
	 hUitvPIihkubhSLMp1yDFtZaqzKCjQxYNAXVyAG9mMhRgLh8GdY8//fvFQ/M1rFi9nTWi
	 lnNB+GGDKizDnYVcqX/Y+2/g2uxXBVdui5qcs6F7m7jyf1zaGcO2Qlx6mrEb+SiDJaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LzajL6Z4xc9/ztTsKsDB9P0TfgFUnU5AEQMoGSbUWNo=;
	b=nqSXEexZyzggMpv61zALkBGwtjrubeZDCq99NNtpPokQFiN+jnUqIAJaNUTegS/MX+pk
	 /3KfkhsVVzWgNFJXAvN22zDNS0ujLqrUsY5vEWjBKNl97N3WNyssBzYdiNJF9IK94mFgJ
	 pI1SwQ74BdiHcMltiSSq1ooB6Ac5suYRHa0ffhBhkbACeEHkXLUi03wl3UT7t1RmBJ46S
	 0O5+WfejTbhh8eJTyo/8E56/KL65GoITjiSI9Q6ZCKo56CtHGuJuDKO7fiufa69TqdLTV
	 4kaDRTDKQZFKIidWxb7+Q41cmuq8g2NlaZFEmAVO2PRkULV5+Kdoy0pMV+9uBvTwcdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016091;
	bh=LzajL6Z4xc9/ztTsKsDB9P0TfgFUnU5AEQMoGSbUWNo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XShcRnpu1xzNqhd4CB9AXYx+uiELafeGW/9BmYxr30uSftMS2Yp4ZCx3zNSADtKL9
	 SrU+9TZTKHtMUtMFcqueMJzBqiA01NSDlVXXT4VGcmWDMLw5pkUQNyVInlQCLO01T8
	 /zEPMP48r3rbK6lQo4s+G24eS3xRK5SJmFFIMpEdAot2SbaYaJJ3daObbA3JboL3uz
	 eByW+IrZLdHziFOmScmqlTobxgd1RmCR0JtaYGj4P1TCVQ3niymf7qO55SgguP4pl+
	 lk4nqhLPaqgxxmXOTaqNThVStbb4jw2S7AdJTcjDM+o3mWGyTIJN3zXOpxBZfN5zxt
	 tTpjzdkjiQowA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 497CE40AFD;
	Wed, 23 Dec 2026 08:54:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D2AD2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08A9880E96
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OzZvRVtXwxzn for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43D7C80A84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=J47/6hHY
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 43D7C80A84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7Ox4WHs6VShgI7Oxh7uD; Wed, 23 Dec 2026 09:54:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016082; bh=a9/Uygbz78ickAzt8lu8iYStO9N7UZ0bIlTifYU0NPE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=J47/6hHYhx+Josoq8BulAjJsu2JQPgF2v73QcvR1cMhHR+dfY4J+q5solyhObcAlg
 o/ykZnWjd2P+jsjmwrULFVErsv14nDZT9v9Re5H3Kge9lun4/uOkOw5KXG+PDgU3+H
 QBYvvgTsSL0Nkb6w6pkAYeCcR8OlaZWCKINCkmHGM5LSkDcTTijs+r4UhsSEVkjSnC
 s3qkQ2LOEfpFk3uYbv1PI8gCHZfoC5DABMZp/WwS8bod7+Ra1PPgNL1GvIKdlj1H9t
 aGQRsLmIBKNwycunbhpO7tG5mqkSXNS35SmInuKBNTHvkb7h85xvRHXqbrN9GVLxRk
 Jgcgl5n4LmuEg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:42 +0100
Message-ID: <179801602155.3730859.8914924432149322113@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260504151657.1904-1-frcomdev@gmail.com>
References: <20260504151657.1904-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLjwGuvlpJSctFywwUIwXXqUyyL//eFZ0fNKiZ0frMl2yzQEx+6/egDS7Yj0674Vqi1lIVvfDaGutU2K7BS1JN/kAdCUh/C5npaDbaKUeAshvV5E4CxD
 Fx7Ln30B6A5qI1HB9zP6wF1FIMJwfM1rqBQ8N37nahmex2XXhhii9x8oPpMJm85IY+wm/AcRqGChAA1l6GfSstINax5qVfATcR3/nWFu2sPp6olVoLfUlwjr
 rKKRMiekeEXf+BrU5slHiA==
Subject: Re: [Buildroot] [PATCH 2/2] package/python-fpdf2: add build and
 runtime dependencies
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> -PYTHON_FPDF2_VERSION = 2.8.1
> +PYTHON_FPDF2_VERSION = 2.8.7

The April 28 patch already adds 2.8.7. Applying this follow-up on top
fails in both the .mk and .hash files. Please fold the dependency
changes into the original patch.

> +	select BR2_PACKAGE_PYTHON_PILLOW # runtime

I merged the dependency changes locally. With C++ disabled on SPARC,
olddefconfig warned about an unmet direct dependency of python-pillow.
Please add depends on BR2_INSTALL_LIBSTDCPP and propagate it to packages
selecting fpdf2.

> +PYTHON_FPDF2_DEPENDENCIES = \
> +	host-python-fonttools python-fonttools python-defusedxml python-pillow

I checked the 2.8.7 build requirements. Please keep
host-python-fonttools here and leave the three target packages as
runtime selects in Config.in.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
