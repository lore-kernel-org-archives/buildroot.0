Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DDF606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hH3c0V11;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fF8I/KUb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B04E40B0C;
	Wed, 23 Dec 2026 14:10:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a4jB9JZWXRWD; Wed, 23 Dec 2026 14:10:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9BEB140B30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035013;
	b=iOyoY7rLP4RnCnJs0WQxZSxZHy84vyAFE9J4q36f7lr4JMUuvXlwDbKwF2LlgrqcTJLt
	 4lkEe4Plq9AQvBRfq6kf/IIkXLLBy5VqinNNgDT+PXv0exhg2DwRure3hybSV2fRK0/xb
	 YJzEhnZ/X5VF1C0tSAzNJogYZnjNS7QMk6fuNTSkxnM4VYgT38+b4LUzORcchrqM2cD+Z
	 w/0NJdNJDPLGTt7ZSKMGRcq/mr0t+4lwSqhNALRA4o26F7Tmk384QQ9ZVfagCyVtkzTxF
	 7BawEAJVvXt3hde8G9nub+CktbmJSTKoldyHG1o4yhE2fdVkJyB1AK0Irra/SzquJ6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JuddM4gNuDUxtln+6886aD5hkuco1eCLcYuPZfsBA+g=;
	b=GFuAi0wcoh1qBYL7BAuh66QHVb4NTgSyRehAxPRdD9DsETmSQRjWB51ei2TYDPoCPo42
	 8gtz5XPsouJnUH0DoAuUbxgMPbnqzswFzHoRK/wgEw+VwIvNKxbNN3DuV8y+KowmGG6Gq
	 3E1HhSpsD+MTuM5EC+hMB9Uw0dH301XpS4ro+iYqBQ1RmRGzWHzd41ntruT1UvM+gm/Hn
	 9JtAbFVnz8id8pOqa8DTvC1PtUZMu5UouhIio39P5C9/paXcV0EmtSYcwXBSN2+BMFC7J
	 o80sJfmx0JgICRaYlUsRLFt/k1LRQMrtXhozRHlVZv2ll0NEfAd1gnqfpJKSOwH/+jQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="fF8I/KUb";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035013;
	bh=JuddM4gNuDUxtln+6886aD5hkuco1eCLcYuPZfsBA+g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hH3c0V11g9yAwd0F1BLuaM3xY8fdhgI6ciYNh2ofIsWBSzRyhTi1JQ6vo75+wGBfc
	 Gv2igYwQYbdQYiy8pxk/bAIVsXn6W0zzD+amKBG4PheDWFGyuHbygSQTQWdL9VgpfP
	 Ni2d/flxfOytNHmoStj9/3CFlG3BUBLZhnuaGgRzsw+yxRdLJ2ufbcALtlpWmFPlyy
	 Lb9c62Qm4A6ykVMQhp9zajcW/HuD7qwFEXWS/8A4nQhxxZcfc5PgsAQPD+T1kwCTTR
	 IWAak2yhzQmEm9PhSCXh4kLiN3y28oVvJ5poDkAkAF2LGIEr4gkV8gRDZ7A3+YP1L+
	 2ZjOr8QNp9hgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9BEB140B30;
	Wed, 23 Dec 2026 14:10:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E5AED3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E836F406CF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QCyC-R_Roe_k for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9EA2940434
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=fF8I/KUb
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9EA2940434
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2Yx85Py6VShgN2YxjS5J; Wed, 23 Dec 2026 15:10:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035003; bh=grfJLw7mbosfF7ZGFFaNtdIzfZe4ofdcvuX+obsVRg4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fF8I/KUbXES8f9lNd/XhyEB1jmQcmWKMQogKDb5uJI3PJ1NKgi/rMZZuBhtElRt1f
 gSYA3BdVcTSS1sk06KIg5LvTCjVp/VzOFfNzS7Yzl8419ROnrLFmi84YS+osd5kMFi
 mZXq3nEX8GbnieUSeWQI0sQGkVd2gkq/fq+gcyB17wFN40r2M2gj2HWul0lFFTTbx+
 Wrgvh415shEXe4ULLTFveOOpPaCciN1OU+znBWHZhnr4000S1Eq5DFVcmnX0ea+6IL
 hRb1UPh/v9t28B/WLHTLjMR0WfKOjxATwjyHFWgmCPWgyyJv5OTMusedhu/ecoL9v8
 8Ss+1aaU9DKGA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: dowan gullient <dowan.gullient@smile.fr>
Cc: buildroot@buildroot.org,
	romain.naour@smile.fr
Date: Wed, 23 Dec 2026 15:10:02 +0100
Message-ID: <20261223141002.3535749-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260709150518.1501506-1-dowan.gullient@smile.fr>
References: <20260709150518.1501506-1-dowan.gullient@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGvVU8ylYz/B6GamIIPQJqK1LWIitUFrKDO6O3g2KQFNIg5ngtPQyrfKNJrlB3SlDq/3l9uRZEJoH4l2GQq/f2Lqkdhg7sdKMu2GbQUpMNZJf8NZ1Xnr
 M56TzaDXTMEMFzuBWjrDrP1JE+Hcm5GPVi/bUw0aO8yW+V06I9j8FjCX+o/yCwEAPeTdy07SmhJL4SFAIsCjTjZzCVbZ6KESux8wDwFt6Is4A+pBCrzojRdK
 K6J3L2RGAVTJZNMUDBSFMx+UbvajZTu9yhnLheuNSiGktK9kx5cEcXqPQWpsWAaR
Subject: Re: [Buildroot] [PATCH] support/docker: automate image generation
 via GitLab CI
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dowan,

> +        if [ "${CI_COMMIT_REF_NAME}" = "master" ]; then
> +            if git show --name-only --format="" HEAD 2>/dev/null | grep -qE '^support/docker/(Dockerfile|debian\.sources)$'; then
> +                do_docker_image=true

This is inside the CI_COMMIT_TAG branch. On a regular push to master
CI_COMMIT_TAG is empty, so this check never runs. Could you move the
master check outside the tag branch and test the generated YAML for a
master push that changes support/docker/Dockerfile?

> +            IMAGE_DATE=$(date +%Y%m%d.%H%M)
> +            IMAGE_TAG="${CI_REGISTRY_IMAGE}/base:${IMAGE_DATE}"

Please use UTC to match the convention in support/docker/Dockerfile. The
commit message also mentions docker:24.0.5-dind while the job uses
29.6.1.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
