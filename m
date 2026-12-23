Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67FF606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SqdIQIjL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C+jpqkt1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EE3B608E0;
	Wed, 23 Dec 2026 21:26:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UPpcOaPo2Ndo; Wed, 23 Dec 2026 21:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B5B9760B4B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061186;
	b=VfN7Ycb8UMysd2MHi1nN3UaWLDF2vKsLK4j9oXKSJlWTlBE9vd8e2d69pdevzuwbxDRJ
	 2sYk9o9TtyG2/jsRHoIU3ZR7DX6EcuvkFKNpzMBLRL+jQO3mTydzOyQWVCaACqYjJuhLq
	 zx11AXdw77cJE7yKEeuUm4pIz90+tthhkkRjCMGi12Ux4KT/lozRvGDJnOHltDhVbya0O
	 0qzwhGrWEIJEopX6nno5pjbbPyM9+h5jNCX3562hE0FFAje7vOZW6NSbI9oEgTC8Nq6lQ
	 Lgxuir+i3qbvpydtzonvMEYiZBFk/Q6Yk17uoxhn94VJRPMs7XnT0Ox4cegAS987RDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061186;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=v03mEBC+zZcuova8cQYehLkYNiF93jxauAxfHNAOQCM=;
	b=qkBnmBwVcp7Wk0z05qAVUlNAE4IpL3bU61PUctJr5/O2sEEGoXv0sUpgyLEUFEZENDs+
	 YNaanlo0fQXfd8Go6XxZ26x2vbpaKT88XZiwf5vnuptkrDihBldGfYR53QHSAdFjmxjpW
	 oBDQAkQpkCQ9U0jKqoGDE1JkQHimypr+ZCMGkq6QGyEJZgEaMFIoeYf5u6rNIkex/9B9V
	 CQq9OQlA/XXZeNuj9nT/lA1nI1e2A9HTH/XOjR8xa6oP/409H119FTUenHoLSdRtVyoJM
	 cjg0OSAO6wQIsqaHYdaI+NPuegAmn1MzG2qoU3QUBLocDQgcVnjDp5BYgYZCvQEar1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061186;
	bh=v03mEBC+zZcuova8cQYehLkYNiF93jxauAxfHNAOQCM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SqdIQIjLNBc2+9HCD4MJZ7UDJCIHkBqb31a1N30r4GCdJZNdpIpAaxFASiCFfrlXK
	 yjo9U9hMXa4mZznaYAziyhC5XbDGoS5onZqcrn9eLa/dlFkUFhAuxVlEphZVwR9g/b
	 Hz0S6th2jAAS5+YmJJ4b3Ojxb1pod7BYqPICqVjP1BgPF8HNup09eQI4Rp9KA5tp+n
	 mH1niEnQaH87jgrT+Caf04Fkyop7XI1Z9Jo2Cw5Ge/udCIDg9C7QuXi6aOygMw1tDS
	 MM/x3KdkByoYpmGP4jn3IOeBfZOHHbeukZqnlnIyPxTEddCtJRCuOVQ9He5ssvg2x3
	 hVvEZbdIc/78g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5B9760B4B;
	Wed, 23 Dec 2026 21:26:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BE363C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 322308101F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fbWrmn1BlxOB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5A77B80F55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=C+jpqkt1
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5A77B80F55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqoxSAbTFSE1gTqpxPhp4; Wed, 23 Dec 2026 22:26:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061183; bh=vkaDCDjV7BpNZ6thjPMgJeOT65VUYu7qqswDDVRZLXA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=C+jpqkt1ubUgt9/rRgThGvbh3KfwGv+QfyBju9zfkBGUjM53WxBoYeS369BKit0AP
 Q7xuDL0ku09lin7Nr+umhvLkqQqc7+shUOx1QevNfWUNavKuNfCtI1MQCg7984ZsbW
 DrNSEHd2eiykiLiCYdH+xnofOqKxM7jPGLw6xd0oBZGvpWcXcyVWMBDq/rF4SshcCp
 YCC3mSCXtoO3MGqM/q1wLLyVgiyCTHXdX9N+c7U2Uu/kdLgxlcaQ91Gr6PokcCH6+L
 4iof/++PT6Seo8UYEWh6Lb/jQjN27OkcHxK4sau66bVd11T9COJDhWbyk+ZFlH2upc
 xwAMavuMomeGA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223811.2094796-5-james.hilliard1@gmail.com>
References: <20261005223811.2094796-1-james.hilliard1@gmail.com>
 <20261005223811.2094796-5-james.hilliard1@gmail.com>
Message-ID: <179806118301.1039469.16891743398834536516@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKSfWab0Q7ECNUxA7DxtBRWsq1zcrzsTs+LqnQH1W4r2BJdGzM168QrZSCHtG9lP0yWa5M0MOFE88tsqcqv11J1lwX7gSLsto6Zjxwyctjbg30kJItCp
 iXTYkAq/FKqG6CnHMm8XLU0iVcCCGc3xonpcVF8NSt3MN2pl/ZY2vQeWy/hERTyqtIupp8fdsjewEDBfFNTIeYA/+vCaHiks41VgWh28o7xhgdlRY7poE8sm
 wiU6ulqzyMPb80sLRzrBPgWWYhucq49ZIbiGLzy2dFo=
Subject: Re: [Buildroot] [PATCH 5/5] package/python-scipy: bump to version
 1.18.1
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +PYTHON_SCIPY_BUILD_OPTS = --skip-dependency-check

In addition to Cython and meson-python, the 1.18.1 pyproject.toml
specifies pybind11 < 3.1.0, while master has 3.1.0. Could you mention
that in the commit message and confirm the build with this version as
well? Skipping the frontend check leaves compatibility to the build
itself.

> +PYTHON_SCIPY_VERSION = 1.18.1

I verified the source and all seven license hashes, including both new
Arnaud files. I also checked that the generated cross file points to the
target NumPy headers. I did not compile SciPy.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
