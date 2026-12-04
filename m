Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500F7606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sQBTtsTb;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=f2NyntpL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B04E85415;
	Fri,  4 Dec 2026 08:21:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ASuRrrx-N__f; Fri,  4 Dec 2026 08:21:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05C3D852D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372493;
	b=X4yTEmhROq+poLDeQqvdtOgaR1G75FYOFnbFihUKLYfCgkER4pL4xqpZ3n/4ruZ3FdUk
	 DDc/3LR/b6i5bu8em2YIipVk7Waj1Yc1X4p74vdFyFKjNNHyAxlfpGh9YECLnn3w0o48v
	 Ih7xV0GYA7pAFNGY08uH7db0J8DMJ5+ZxjPjIZscJlFiQ15q6/eoZMYIofXIPfrAtBVyV
	 oMq1IO6hEItlDDezb6j2EVPXr4UWJ8C8mwJvfpS3iitJq9YNX1DnOU68myl+nWuPeiR7a
	 2Yt6I10HUi11oRGVy4jcKbofjN0/Tv3HRpei2gb4iIl5UtfJlzFFot1ft3hPUeICCuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8b0OKVBNPzF2WO50dZWCXQ2fD4p3PR0D0vLjP3uStn8=;
	b=EWpTikVFmWOp0Rt+LiIXyM52APcLnkt+BcZvlvEb9chcSMtYKsHhVL2D/vJRKpZbR80y
	 BnvVnzrhNUFb9/Rhfe7Lkq64qiW7p+OiFADEeTIDlY/G6LTeWNLW6WlkNGO1fw64rYgTu
	 3dBBRCr3l7fUwbnLvgXAV+Fq0VhR3MC3xlDIyRelzcas+zcqYtLnfLA3piqqA/WblEEGx
	 gBPKb1J/MCzrwTTdF6OIbvcUdlIeZp+oz1kD1ajt9XPt0e7cxpaIMONYAnVAqZxWbeUyK
	 5hfQQwO+hPezsrSqh090xO5lq2fjwZ9ekQJM+JEbM+ifyd4V2/ebexCHb9qDjAT7T0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796372493;
	bh=8b0OKVBNPzF2WO50dZWCXQ2fD4p3PR0D0vLjP3uStn8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sQBTtsTb6Q7WNbgGk04dIYJwEEQ3zbs8IGqG4Rhf4rPOrM3VkwTPBKnat+Xl+Hj3e
	 nUfvegSYadiT7SYVc9hSc9yRI1GFFte0HfOdOeJNlOqsYLXyBVYWWQGhFOLDZLT5tR
	 i2J/DW2jlmuhyWh3aMweQ08lKhBnC5IXS0MuVCWgETQf7xU7PDQa1/3emxHlfTpQgd
	 koaUCJ+aVUBBcXRRH4q7IGaP/fhxfE7ScRQSV2mKWi8+UbgAmC0xY2PY8FobEC/2Xr
	 d8Awz7Ofb6FR9Q83hwNeYJwXGD3DTODctCew68NQxyw7p8fxeyAF1vRDjqU98cz5tk
	 +2YaZOwzpfJDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05C3D852D3;
	Fri,  4 Dec 2026 08:21:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 643C1325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4A52240AE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qmQvOfxWclT for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:21:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 121DE40AC8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=f2NyntpL
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 121DE40AC8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:28 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=f2NyntpLGuyXGvgzmTJQDCF1v4kN0iAhVvCDPhBU/t0rPfqv2fEKchvJIcrIoj1JrUF4Guqc/3JPbbmY/Ver9KonHja5DbQHeXAtHxUyZUfEFZTks2SH7HCPKMQiz1ExnLmaPTSIlrEudwsrVZ771zRXqAQzbrW1RnqwdXmDpiZn7FqLdtXpB5pxSrc3Yv7DsxRGDAlrPozSOxSRUChmKOnX1LgLvvGLZLfHDlF7jigQrXaSIQepuUslwa6H+7y+jMiSySp/Tesf0V5HgTFbdOugaXcqd4gyIEYVPvOWv6ANAjB/WHskCgUEr68tsYou39CJCNPJMJZx9JKjl6yHGw==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=1ACkvIDUqb8S0EErONxwavE2DZ45QfzqKLOf0hmd+ec=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1275413643; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:21:23 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOXi-000000091hm-20mn;
 Fri, 04 Dec 2026 09:21:22 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261203210132.93306-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Thu, 3 Dec 2026 22:01:32 +0100")
References: <20261203210132.93306-1-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:21:22 +0100
Message-ID: <8733sdpibh.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/openvpn: security bump version
 to 2.7.10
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/OpenVPN/openvpn/blob/v2.7.10/Changes.md
 > Fixes CVE-2026-142094, CVE-2026-135412 & CVE-2026-142125.

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/852a53b25bc4d28470204e3ee922df07155b212f

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
