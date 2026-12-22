Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A11E606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Wh/2W101;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NJooUYTH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75BD060AB1;
	Tue, 22 Dec 2026 22:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Va9Gqnisvt8i; Tue, 22 Dec 2026 22:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E8AD60AC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980014;
	b=DTFQJeYWpNDEozzDmp4KTtFY+X6RhsU5XflvGhePhc9dx16Mz2OP3rqvPPgJKvlcaak7
	 KX32o9LMpjGqcfXhag1HHvu2w5tapfp2L45A/XCEFl0jNlimAr+ReOAcloPUJt8XgmdPf
	 1S7bTucjOVWlZOQ62khRVOLMZ9v/duJDYXG6wY7wEc3UnbXG4DbhyJjU6ne6us6E9XXxW
	 7H7nv0X++Aqy+O9xajjKUhI5HXk3rHZnXU/VcqZanBOn5XMYiJqSbbS5H0la7oPThl7u4
	 StSARISau+pKlD05uZAmB9bgNpNPqITMXy2R5h3y7RTg9LcFgbdM0iJaEI4E4thq8mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M3ySnkYcJQW4MCndNPRXlJjDl4UbGix7EjhW5vIM4vg=;
	b=Ig6ntiu8/IrmZc8+UedP4jYjliSyptespyAkLJrOLHOT1+NngmaitTPAXvQ+YD+Gc9G/
	 H+l/eez5LAWufr2aDqa8XhWaoSVLbTha1zTH/qAQN+g73KGvj3gjEmPva7Rwq4/g1pSLX
	 JTnaMYTsWZovzbfGYu1yURBjsi61UG4SQIK1rGUa/Ed56zsg6aj8dnOMym2G2DIXsnmLK
	 NBM3ktY8wBTIKZQXsCImedueI4QT3OlxVPzkaXaqsfoc99uuVH9v9OaDX+RQQTaw27M3f
	 uiMooNf61+vWAvlgAFEPrfJvrjGb4mootKTVZH911NCW0mexAKCKpYGtDZM68XFwc2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980014;
	bh=M3ySnkYcJQW4MCndNPRXlJjDl4UbGix7EjhW5vIM4vg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wh/2W101gNDmAvlvvkB+1oUgM8N2a4fIiZtu+5vQaKbQcJg5AOZR0TxPsQb0gZq7D
	 93Sh2suIh/6yUNhYVZLKGXli/TFYakMHNbOlYDBo9L8pl75LXr9DLN3V1XuQ86ECeI
	 HL5GYXVUtHZWficZTel3Varo38JOD8IuTXY43NYt0isOArnCZ+xGC6NZwHzrSj9E40
	 tzHfgAsWtJIeMBR0nGbfiAvJjNBtGB22sKvPQ3gGwUtFBx5vEABlO0xNoCWTYTLZAR
	 41RUFgrvLsH4SKEeBe7jx/nMQreXEmlnxFZKXNICNy7NEmhl5EeB0LIDH4SRSG3clO
	 YmFdCvD76uTKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E8AD60AC7;
	Tue, 22 Dec 2026 22:53:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C7FD430A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA566403F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sury30Q-qMDN for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99E0B403CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NJooUYTH
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 99E0B403CE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jZxSCqgW4Wdg8jZxf512; Tue, 22 Dec 2026 23:53:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980009; bh=XWg3H575ihValetOrTthhCcxSa+7mvht5yXrHW1t9OI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NJooUYTHjWNXgVAHw2gb9koxpMMaXHZjJXvu49te3GJfHqUOLhF4joMJ/B2fJTR6f
 gI+bBlBt0ma4T+EVAXnuDKrJitj0p1cG9k4PDaAjQFcTKwubkOrwwzsQeVqnLipL+5
 YOb796lTzD1849GrMhQX7pLjJa3kt26QnslvqejGnXR4lH9t9KG0jq8TynnLliUcCG
 oGcxadPkySK8GPgeMF0jzDNpuTOQP0XpEOX1KQn6f3oTq2S/A4cQFvIu3WTlKPkekI
 SVEfsfmXtS1/425yhKk4HcLV4rpMo8XiYCUfx1NPMmvQQK7aai74NGPaDoxI77Aw+J
 vy6smxihZP50w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Jakob Kastelic <kastelic.jakob@gmail.com>
Cc: buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>,
 Dick Olsson <hi@senzilla.io>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:53:29 +0100
Message-ID: <20261222225329.1490490-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260205220324.1932848-2-kastelic.jakob@gmail.com>
References: <20260205220324.1932848-2-kastelic.jakob@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPvSJHYH2y/IceTQdW0MLW+2TurFNrvCiFNC3FzrH7UcjADkwiIgrUABZTJ6EtNiBVLG3IpboDmyQR8q6QIHvQg9rBoaSVcogAqqMrf+Ag27eSIuji8O
 /Y7NliKZLdAed6h0tPgxqhlql7QlXUk5C9sKmx+o74HyMPINK/trcWuZKCFd4JGXjs0N1eETyZCHKU4X1P3+em3FDPcVG60OsUslLYmALz+tAVTSGPo0c/g2
 nOHs3oRlWUtHNPwlINIYAJb87/1QPqusn5utB0v8wH8l3b3gssD4+9Uvy/JAZLf1DodmngCFy6EE/z02gLSGqbh0jKy0LAdJHEzPldB988/CNvLrsZUGKYJZ
 glgydOmss7G14EGANRjMc30VEzitvCxN+9lq/L2EEospRQhUff+lw+2bXDhb95lqWpBh9i61jU4+Zf3M8ulM0VKXjlqAtQ==
Subject: Re: [Buildroot] [PATCH v4] support/testing/tests/boot/test_atf.py:
 test BL33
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jakob,

On 05/02/2026, Jakob Kastelic wrote:
> This commit adds a new runtime test, in which TF-A loads Linux directly
> (as BL33) under Qemu. This test is used to test the new TF-A flag,
> BR2_TARGET_ARM_TRUSTED_FIRMWARE_LINUX_AS_BL33.

I've run it on top of current master (033496e3b6), in the Buildroot
CI docker image:

  $ support/testing/run-tests ... tests.boot.test_atf.TestATFNoUBoot
  Ran 1 test in 2696.226s
  OK

TF-A starts Linux directly, OP-TEE 4.9 is probed, and the five
optee_example_* programs run. Nice to have coverage for that option.
Some remarks:

1) check-package complains, flake8 reports:

  support/testing/tests/boot/test_atf.py:97:13: E128 continuation line under-indented for visual indent
  support/testing/tests/boot/test_atf.py:97:28: E202 whitespace before ']'

   on the fdtput call.

> +        BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
> +        BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.7"

2) Why v2.7? qemu_arm_vexpress_tz_defconfig, from which this config
   is derived, uses BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION.
   If Linux as BL33 doesn't work with newer versions, please say so in
   a comment; otherwise I'd use the same as the defconfig.

> +        BR2_PACKAGE_OPTEE_TEST=y

3) xtest is built but never run, and it's one of the longer builds
   here: either drop it or run a quick "xtest -l 0" subset.

> +        BR2_TARGET_OPTEE_OS_NEEDS_DTC=y

4) patch_dts() uses host/bin/fdtput, which is only there because
   optee-os needs host-dtc. I'd add BR2_PACKAGE_HOST_DTC=y explicitly,
   so the test doesn't break if that changes.

> +            "secure=on", "-cpu", "cortex-a15", "-dtb", dtb, "-smp", "1",
> +            "-s", "-m", "1024", "-d", "unimp", "-netdev", "user,id=vmnic",

5) "-s" opens a gdbserver on TCP port 1234: when several runtime tests
   run in parallel (run-tests -k, or in CI) they would conflict, and
   nothing in the test uses it, so please drop it. "-d unimp" only
   adds debug noise to the log, I'd drop it too. Also the emulator
   already passes "-m 256", which "-m 1024" then overrides: fine, but
   is 1024 needed? And "-machine virt -machine secure=on" can be
   written "-machine virt,secure=on".

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
