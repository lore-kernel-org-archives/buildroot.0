Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB6E606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZSLqLUdq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=EP2u+maX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E41444069A;
	Sun, 13 Dec 2026 20:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qrrIR76COLtm; Sun, 13 Dec 2026 20:26:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DD0540681
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797193613;
	b=QhOzhPimoIxG0X7oK9KVpgD2NEDRURTqLA0fALqO6XpNmmcym9IfcZcaWcvyK/Jo4bMG
	 YkcfbeJCdoUMM8FZOlm+qWhONjQc94YnxCTf+MG7ZstQ0MWtv8m7CZGUUbmcfqUgZm3Rv
	 LXUyIEfL+bl00BfcSxM3MkLwgPMysxIVMy5dPnJbeptdEjenkfr+J1kyGRMKoQtZSfPW7
	 m1XOM7j9p41cW0GvlabGSbzYOs5ejyDuPtY+Qk5BP6eE5RDaXAaW+sBaOTsOEiRQ6nWjq
	 QUNMm9CA5UI/3nbpu8JyBg0OxlvC2h4VtOb2fbXitUbLKVlUGWm570hTcTY5P9YOafA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3klFcl99d2ydEf2bOwUktH0RHSFTsQNpuNj15CCHipo=;
	b=rNx4agLmnsrY0HwbnojYgFxIqYkpivNh07HY8yU6tVcfxBzTnxxAGGV8BqW7LIEz8CWf
	 s4f0qYifx/QU4woxODAm3mscI7GvIG1KElb4sKeCDSsUSu0ek1U5G1l1wDlDtGYxXEXda
	 IZfkcXOTZtm9gpY8lUMdi0x0cIsnZzo7tQa80deAV3uD9OlxLBC+5hvaXLY4GnM/+gOG+
	 JZRRNXiLr0f1DFi8c5fxAVkxzvfmxEYov1O/avuwBCOVuv6mhMSmC681wN9nU6+gtixFa
	 Nrglqg8lIS9o8QoeZZ1I+T1IZPKRAq2qKDipr98SnMf+TdumMS94BHl1Qp3Wo4P1wDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797193613;
	bh=3klFcl99d2ydEf2bOwUktH0RHSFTsQNpuNj15CCHipo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZSLqLUdqnqAhvNzOxm2DXHvBKpyr150JUOWcWD31kw9gr/c7RkaDNcN07RoxpiNP3
	 1NdICxCVdzW2ezTFLUchawnhOdJgCEfFL5Yci7uApS8dJXYZtnbIB3jjLthshxetZT
	 EB6retBLMp2F5GAXB/3F/o/yLXNDDfTTkdp6WkvoCTR+EFdYDInZfQvb7W3oZUqJpj
	 TRHgha4h/yyE1dir1xW3/PrAIaD5KtxzkevZQYcNS5JeJikRVuRa7s5h1G630UWQtk
	 9TBv8YDsTNCt/xBEzGKl9lRZnYAF2YeLvHbS6fs1EC6pFlqd4CfVM3PMYqisQpIRAe
	 VQp4iFN/YC54Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DD0540681;
	Sun, 13 Dec 2026 20:26:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9425D364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8641F60664
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PIeW_ydmgomC for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:26:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 521AB6060C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=EP2u+maX
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 521AB6060C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:26:49 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=EP2u+maXCiBwdhqVG2J5uC4o0JsyoknBW2xFs/eS0EJxJq2fsnNEwjQLgKM8gtOAkm9wWdrQmaFYFJj0wagQGZb5mdFgbZAuyFA/n7dnD9TG+aopupTNgK25KemFML12FYiF9/vVIpaWKm0xQGnTIYIslYmwU5/5DG779Q1E/S3vS5M6H9jisNXwWzRPyGZ/R6dIFt1GmV3gn+OO9vu2KcBHk8Jc0cR8zsU+JWFkTE5lPTlNKBJEUjcig36hq2Y+2oMM7nFYdUpwhQiZBPT77BLRrDurhBA6yx2HsgeD7uGea47GvsfP8qAhjcEZgN/SvNy0cy48IITk4tFojhIH6w==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=jLsFUXWsRkg8O6mHBTdeUnKnXk2Xb21WQ8JaA4jSonI=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1100326981; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 20:26:45 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcq9c-00000000oBE-1E0Z;
 Sun, 13 Dec 2026 21:26:44 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Christian Stewart <christian@aperture.us>
In-Reply-To: <20261213184045.3652569-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sun, 13 Dec 2026 19:40:45 +0100")
References: <20261213184045.3652569-1-bernd@kuhls.net>
Date: Sun, 13 Dec 2026 21:26:44 +0100
Message-ID: <874ichj5a3.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/go: security bump version to
 1.27.5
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

 > https://go.dev/doc/devel/release#go1.27.5
 > https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

 > Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
 > CVE-2026-97048 & CVE-2026-97047.

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/e08f3d0cc49025ddad3460cec5bd0b2df0efe572

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
