Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D826606A683
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gzfJ7oo8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=B7+a4RLv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFBCB80FDD;
	Wed, 23 Dec 2026 14:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hA4Tff8DJesh; Wed, 23 Dec 2026 14:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1262A80FFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035056;
	b=UuVUoFSTC+vmaDucqp4uAZoRAUz4FAdGpBNYiIJisef0QDCJd5Rar7YEFlJcKlXYd/nX
	 vTv9kGTLSBjwZZgrXBHAj4UmGqMg2CZ9a632vuQKLPvjrKhJh50JTeBGmJ9MJaH5WpJwh
	 V9cvQZT0d4Jsypb35zEgd9nAYIzoM3gcqhvUi7fbSOrrMbrbHFxLiCXumSbtLm9VqKTWB
	 CJJMqKldSVz+WcXZgsxd0hoZ4/yBwwAZanY1gKgQMUUCdG5PP7uY4ZcJQLUHxEFUwwTg6
	 ljPu0b5FhNmJ+LrvdZrvKMzu7xGJ+XGKMzmlRuyX3X3z1BQw8RnisloDXTFdgvGEGMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HbciS9lOWGF7czAhLm3BKRjt5W79M+A1zwp4yu782xU=;
	b=Pzy3Lm//dzlTtjXwEipE2Csk29twXMukdXlZtTNb/ASsAuqV+leoqYaRIkLI7HQ3qXEH
	 Q1BWgMAkgYU7eNn+208r3qEeZoeX35syyFPQ43RQ4oVUQh6HmFcj09VMeYvnythqO+znX
	 kvow86SVdD7FGM//sJWt439olTamrbgO4/L4tiJP7bsPwEicaMVlIPU24lCdfRaOKgweb
	 JnNvxyqrTyIwHfbuxiMSTYLUQsnR99yogBTkbMTGhGUoSO5waGo7tohTpYLrmT84NJmEw
	 2xWTqWkLk4CKci+L3tyeRTRbbhx4l+uhTYyLm3yLwNa6P1lIQ+j9vN+Oeo6UIv2Ntwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035056;
	bh=HbciS9lOWGF7czAhLm3BKRjt5W79M+A1zwp4yu782xU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gzfJ7oo8vcakpNnFS326E1FiqBAZvUokjmBMMBkr6g4NZRI9bJWVqDUjwJDDB339o
	 LPtni7zoJAhIHCuvit+ZUAzaSMS+RyQqllftBiYtwjRVz6+cQgof2g5t7f+g722TV5
	 1lMb1hew8CVnSlSnFPqVxmlev948FTifd8UWAJIA5fT12vsaldKX9g3K4L6VykyH34
	 SwbRmaHDDjyowGNIS7ZP5ovtGVGmpFhjPAlcTZB9m57r8wXvQBDbfE9Tq5C1aw13Np
	 ISxA3Enw8YH8p3vcCMePZN7UFTuc+bFfaw3K5rfkONSgjRCz8QgDOdNHyTtD59C5I+
	 WwSdOvrz7vJ3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1262A80FFA;
	Wed, 23 Dec 2026 14:10:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B32DBD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9991C60B4A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNCbEjQwkQ9j for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E69560B64
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=B7+a4RLv
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9E69560B64
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:51 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3JxWkWKV5J9gN3JxGkeJ; Wed, 23 Dec 2026 15:10:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035050; bh=YBmfw1ofzQJttSZgaTj1w3X2Z+l+yCe/kxZut1YNxfk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=B7+a4RLvviVLiw8XFpY9FIzWaYiwk/XcewHMf1cbscih3IaWLrYpWmNectl5XE8ue
 sGKTL7oGQ1fSpDPUepR67H27Xf0PC7m0H/0Obw2ZOR/aQb7N6ZMOXP2y3xfN1DkWDw
 7VIsfGNvkDMrgtnqj2dsvcRS33wdBBMzZb/AKMlnA2OYMhVVIEyA0MXYTjgf+CiNxd
 /kePgnQ3CmikKpRR7oVMD7n7m8yjP7w6a2/hSdCdY84IlNT/gvxdX0paGOI6wfiIf2
 +h27Eo95bIYBOGnQHZr7FthMD9M0xPLoy85HWd9YAQ0bduWiZ8kQ1saZDUI8oQy2bR
 tlbGcYZcCZ1ig==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
	matt@thewebers.ws,
	ju.o@free.fr
Date: Wed, 23 Dec 2026 15:10:49 +0100
Message-ID: <20261223141049.3536712-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260914074204.65594-1-yegorslists@gmail.com>
References: <20260914074204.65594-1-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB+ayZQP/Ho8r+NOf34ctvdgFQdxhc3Se9fKgi1Px0+YQeWvAQLwHkncbe0ekNZ90wQ1wR0HfLwLVkd5m8ZshXy6FdcFYXEg01DqBbFWMw2JW5yKwacP
 JplYrh8HFhnn+M90lsvmU20RLYyuzow6xqgL7GaYIuSjU65YCgu8pTRHUVHuuTlSUcdob6DDeCkDtSs/kddiBDs+DBpEcweRQ5N9lufHjm12wDdRQ0yCdMGI
 IogWADFRAjCWqSqoGa5ZYphMzGLdkIZA1IHPNFDf4Zy+vFYzMU49JFXIzOWJTDoJTVCTijVz0y4PDYiJPEePWA==
Subject: Re: [Buildroot] [RFC][PATCH] docs: document check-package ignore
 list and GitLab CI selection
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

Hi Yegor,

> +  `.checkpackageignore` lists the pre-existing violations that
> +  `check-package` tolerates: one line per file, holding the file path

This applies on top of the AGENTS.md proposal in Patchwork #979. Master
has no AGENTS.md yet. Please indicate that dependency when resending and
include your Signed-off-by line.

> +Independently of the branch name, a commit message containing a line reading
> +`test-pkg config:` followed by an indented config fragment additionally
> +triggers `utils/test-pkg` jobs for that fragment, against all toolchains.

Could you mention that the config block should be the last part of the
commit message? The sed loop in generate-gitlab-ci-yml reads through the
end of the message, so trailers below the fragment are also copied into
defconfig.frag.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
