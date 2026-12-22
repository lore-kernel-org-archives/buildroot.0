Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0020B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z5mnCHcS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OAC3Vu4z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D10A180DF9;
	Tue, 22 Dec 2026 22:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7aIv1Xn4PTVe; Tue, 22 Dec 2026 22:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E9029808D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980007;
	b=WPdXgmDTCsZxq+28l//nyEdgQWblzGjik5tccwTcMGBktNK8APDGNjSDNmuhW+gVPgo3
	 8rxVdgth5tBmwbLhAdVMiE3zgayCn5EQQEibdZndOK42QmTIq72+nK4bI39utxBMRuUsE
	 gbV+WYQw+ySqvS8459EFLGMkdlv48xel2UgGyo0R7zFvmj6aS5sswRuJX8GEgyBxFkXXk
	 VVb0H2JamxO9XD4tPb0L+fIN8SPnO9qWv5bHVibjaj+X6/FS0v24OjXSZby9MrpZ5JLfe
	 WWHUDHRRteNqHObuoE6/ekQZvjOPK+hGBBVOsgWlRN/gy7gHnYzacIGsoXYPPnZWoHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=G6Umt6Gav+Hup0cVzumseGicI2YyPQQ58PaQr2tR0iM=;
	b=ArXp3qWmyZHond9mFlCFfFOIN/rkszteUPSCPhBO9Txmp4GRF7H26pb8F0tSodBqv4Hi
	 UteAXuP05Sd/57szvrj0NJacOugpR/bqxTkGU5b8rTSfyCIjUqyHDXq8EKxgHC1DlzzBE
	 wFNm8Is/foN8lThObDOZyRo2r64Jln13oO0ZZdO6Wi932/WI0kE6GRSQ0ObOpGXCCm43+
	 8aBt6+ZI84M0tsCfLgqYsEHR5PZs+uOr56vYIInIMGCne+zwkR+zqc4SQezylg2aHGlyx
	 bbIciHLQepWCFu+YnaNLtM9KoWUocZwiu5nY444MOVWpHJC/K8fDeJyjcGgFG8MCzlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980007;
	bh=G6Umt6Gav+Hup0cVzumseGicI2YyPQQ58PaQr2tR0iM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z5mnCHcSNo3vp9OvjDCe2AcW+LdeB2mAByL85X4Ks6//Fdo4Wlx/RY+UO/QKVzb7B
	 +fjsjFIEfZc2p4lYDnyT9YPpIfcKhop5bQFwmkypyHvzt1aAaE89Tk9MINBppmKypO
	 XLXryCXyvexXU8D1zqXTlOqvQd8iHdE3N2HA5v92wXCX5fe1J/T1fAWa89Y7NKLxyN
	 LbazUmJ2A2vrQz090V6tN61OG4YjKXzZjKi198BnABwmXqDYMs+k68/QlB92D7heEG
	 sT7NCpOAFoj9RWLudRz3SoWLmoGFs/DlcT90aIiWZ3e1TMNFRm6ZpmIDxFPdO+L3DA
	 kctbp8hVii5Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9029808D8;
	Tue, 22 Dec 2026 22:53:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 15EC4352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 104CC60ABC
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hXVDL-obZyPW for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D2D760A9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OAC3Vu4z
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D2D760A9D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jSxCnFt83fQg8jSxUOaJ; Tue, 22 Dec 2026 23:53:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980002; bh=MMpSZLRFVqve4eIojWqupsheSPskkuUcxeBncndDGL4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OAC3Vu4zQR3gJmbxQyKG5Wncvxb0fRPl7A1cEpoL1lsCJ79k/XT8rToDzwVE5EBQy
 csljX4+QZCTIEdvjdWnSHitb9mhZiXmVi5O86QSm6d3iXLHDkFyOz3Acv3KBjwWdOr
 UcNJ6qGWUDouQHnjXNiMqjo/qYa3SHRZicWJauIcgbOC3vUvYDRnyAJkqQnAhZRZGk
 +t2iURR13sVVTNYccRjsJjoM//a/FSyBWJaDJ12BRAn8pN7LaE9V9v3Jug6D8ZLJVB
 +0Okho3aZlxNTF3J7tPP/VzF3l7cjaQHEhSYpRbYO/2I5qGrUU2WWITQHkYYKb7ZbR
 kAqSOMBReg/7Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Michael Cullen <michael@michaelcullen.name>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 22 Dec 2026 23:53:22 +0100
Message-ID: <20261222225322.1490326-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260125122022.667915-1-michael@michaelcullen.name>
References: <20260125122022.667915-1-michael@michaelcullen.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOt07xs6LOfF4H/nCipTneopQ9COz6gqrl76UqHx7sFf7gEfxOzW8/NUkWSvbHIY3VG9+y8aJrSc5PD/9VjHBIfq8cgH+erQGpAu50H2Mq16jBwxYSI2
 4pNESiDp5VgKil2+NHQRRJP7tKnXK+okEpzYUoXDTatWOBLom87qX+soTlyi+ZRbCiRTWKxiYhpz9wVH+MlGt+4qx0gnlz3h2mu23gD06JvEAPEmM9SFoCnI
 STfJg/OicsCjG8JOP7jMqJ+0ajRfUlKo3eOOqbvDdtdDKkMwrLHEtvPQHFtCTWM4mVs+wcXQV/NKfui/4khf5A==
Subject: Re: [Buildroot] [PATCH v2] package/zimg: add zimg package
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On 25/01/2026, Michael Cullen wrote:
> This commit adds an image transformation library called zimg.

I've build tested it on top of current master (033496e3b6) with all
three options enabled:

 - bootlin-x86-64-musl: OK, zimg_testapp, the zimg_*_example programs
   and zimg_unit_test are installed in /usr/bin
 - bootlin-aarch64-glibc (gcc 15.3): FAIL with
   BR2_PACKAGE_ZIMG_UNIT_TESTS=y, in the bundled googletest:

  test/extra/googletest/googletest/src/gtest-death-test.cc:1385:26: error: 'uintptr_t' does not name a type
   1385 |         reinterpret_cast<uintptr_t>(stack_top) % kMaxStackAlignment == 0);

   Without the unit tests option it builds fine.

So the unit tests option needs either a patch for googletest (it
lives in a git submodule, which makes patching it a bit awkward), or
to depend on !BR2_TOOLCHAIN_GCC_AT_LEAST_15, or to be dropped. Since
upstream hasn't accepted the install patches yet
(https://github.com/sekrit-twc/zimg/pull/233 is still open), I would
actually start with only the library, and add the test app, examples
and unit tests once upstream has them. That should also make all
four patches unnecessary (0001 only touches src/testcommon, which is
only used by the test app and the examples), and AUTORECONF too.

Other remarks:

>  8 files changed, 407 insertions(+)

there's no zimg.hash: every new package needs one, also for git
downloads (with the -gitN tarball hash and the COPYING hash).

> +ZIMG_VERSION = release-3.0.6
> +# This project uses submodules so the tarballs aren't really useful
> +ZIMG_SITE_METHOD = git
> +ZIMG_GIT_SUBMODULES = yes

the only submodule is test/extra/googletest, used only by the unit
tests. Without them you could use the GitHub tarball:

  ZIMG_VERSION = 3.0.6
  ZIMG_SITE = $(call github,sekrit-twc,zimg,release-$(ZIMG_VERSION))

> +config BR2_PACKAGE_ZIMG_TESTAPP
> +	bool "zimg test app"
> +
> +config BR2_PACKAGE_ZIMG_EXAMPLES
> +	bool "zimg examples"

if you keep them, please add a help text, saying what gets installed.

> +ZIMG_LICENSE = WTFPL

OK, COPYING is the WTFPL. But if the unit tests are kept, googletest
(BSD-3-Clause) is built into zimg_unit_test, so it should be listed
too in that case.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
