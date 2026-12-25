Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3836B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KPD7w/iu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T4cveHlW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B031180DAE;
	Fri, 25 Dec 2026 16:23:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lJvac8FdPxSX; Fri, 25 Dec 2026 16:23:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46D9480C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215798;
	b=Q1L+rnguVKZHh6ZGRkkrEmIlkt20rJgOy0uq9XqHSQZYlf7NCPTxDP/Si19Wb9h92b61
	 RWKNCrVVc5Vr+xV6qSR/ByUAlDOH5cdWpuVQUhIpdUT+3yIZ8rmgsnqPcccgjLdSPh9qc
	 GYmDH5Vdd9rvwoOtVQvZTJXmh9g3cH5Yn9Pb56wooAL+sRiPECWx4/0TmkxnkCuT7JNVU
	 u3DnAIachZaz82N0HjYWgj3H6j2CgSr4FzFN3KC/hXCWbWVFgq22k0JnfONyHzw8Ym/XI
	 Fj5kLqqBl9LyZjephD5vPBpmS4FZQv3gkG31AxsE4GZ/Z6bv/Qao/aAtwFDzsBBQj/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215798;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=UKBkoQiawlZUeT+BmyhcFzm6Lqr7isL5COC2Ffqx9R4=;
	b=Hsm3rN81WVTnykvj3DAiBZBIXLzciQjwBtQ+eQ2kRjR0tS3lSH4+kNE33fZd3jMTyJRv
	 Jnd2GOhehfBoVIXAlvSoIJpKZKZAB6W238mUhslRIVG6aEEjRRyxiGwFV39b37gGl6nbV
	 XCk1jeR842MapsKn7GX/kiqU4Ag0GZTBZ59+GzE+L5005G6gOruIp7AZyqD9qXkoLNAsk
	 qW4RQ/xvBOasRkKNfTVHiOqYRmDj9S4hvCZBalvj8nS5qSLd4aMUinhMk1od+4JZTwTVL
	 AYWudVqlF3n7I/EoRU//PKtIbUH/7lZ44f5Us3+/vfTCmQ84VlpgWKf7eq66/GF675g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215798;
	bh=UKBkoQiawlZUeT+BmyhcFzm6Lqr7isL5COC2Ffqx9R4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KPD7w/iuG6qV5Enrkf9DYrdqaZ+Wn0RC8KG95+DamAa1PAVbvnpNyG1nRgXlehjCf
	 1f2ae4icKB0Ktruac8HUUOijUL9tO75U6mKeJ9XhjA+h1h/cwxDofYbhuOg0WJarFl
	 /0tE00gxDlEN4u+VX6Fd3Y5YYhjBF1nVfYjiZ2rfSiQCZ8aSOzBSVld/OInIFEHhLC
	 3HdslsDW87Il6V43oDge1kI22E6lfRnlosJd/z7OYM2R8rv1IAvFxgsCkb9xtHYHzS
	 Xhq/x6S3j/1FYUjcVUTD/REK0rz4wHP9JYaXRByqmVNgM0Amjj1pW3E5EgVY7sOl7c
	 hNq42s/H7ErSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46D9480C77;
	Fri, 25 Dec 2026 16:23:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1144B389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0312B60626
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-SyPCmPUyx8 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 39ECF605CF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=T4cveHlW
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39ECF605CF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h84VxyWTSct6mh84VxFdTg; Fri, 25 Dec 2026 17:23:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798215791; bh=gW6NRprqKlKHwHn23tExLcFMhN1+qDwI7bkgKWqaLTg=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=T4cveHlW4i5s/X0x37Ctm/EMQzs3Re4s5WLt+xUGS1/0MwU1g2d0oOvtD/GziJmbl
 D8rTM/nmFUbERb85wx14gxLZF1QMk5/dvT8VaWsGjFSCDsBIEaF6IySlhn/Woa94hJ
 t60+wD1UcNOoZ/YNndnOg9t9SrbJXPkMtB7p24wUZKWBc3NARzirPQarWzHgNHXbLF
 WdYQ/JMh/zpFTLiB706BlaaXY6aGrJPHKPgpwKrcqHiCb6fbRgEd8Ve+78PFvyxitd
 3GL8DqzbGjz56i39oFWStW0N/ltpKDpzxVq0+8J4knSTVfp/R4JPpMze9+z8nu0yKa
 eQLX/dqtITc1g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
In-Reply-To: <ay6LAvl-gaHQW1-2@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-10-giulio.benetti@benettiengineering.com>
 <ay6LAvl-gaHQW1-2@windsurf>
Date: Fri, 25 Dec 2026 17:23:10 +0100
Message-ID: <179821579096.2548516.9194610582907115196.br-5203@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOr8hmEyYjXGIY+dMSxOabopWp2is+ESSpLoKnR1RPgAIYERD44s4QfV+C5EN6v0/ZhRK1wds1Gvqi19quj7a20ZTwP2iSzsy+MlqWVQBkZECaVFQzxt
 PFcHEupJvbYlUnF1EEr62ELMab4ECscygfQKTIvX0c5Tsc+ryTel8rMWpP4J/KEzXmeTw9LUjEP4Ps4tRFUUlIG6r/fxCr0WitbTt3RyNQ0TNfldlw4FRmis
 tICwiyAzy5E6VgBWU8tRWeh9MFW2yL/yTETalEC89ooQ5qe4ap/CMekBrJWcI51MBbFN6JDXsSiPi2/ve5mtFA==
Subject: Re: [Buildroot] [PATCH 10/10] package/bullet: disable demos when
 extras are disabled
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> I've applied to master, but honestly this feels meh. If demos need
> extra and extra needs demos, then perhaps we should make an upstream
> bug report so that they fix their build options?

I reproduced both link failures with 3.25 and current master and
reported them upstream here

https://github.com/bulletphysics/bullet3/issues/4852

With Extras off, App_RobotSimulator_NoGUI still links against
BulletRobotics. In the other direction it's just BulletRoboticsGUI
that needs BulletExampleBrowserLib. I could build Extras without
demos by setting BUILD_BULLET_ROBOTICS_GUI_EXTRA=OFF.

So we can keep the other extras without building the demos, but we'd
lose BulletRoboticsGUI. I'd keep the current settings for now.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
