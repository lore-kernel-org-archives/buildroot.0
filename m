Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D7C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dno28EGk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ceIClvCF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C211C40334;
	Thu, 10 Dec 2026 15:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THHqBKT1AgFd; Thu, 10 Dec 2026 15:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FEBC40417
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917091;
	b=mV6Am4WIl1rEzzctfIuUyYKNoYLZBiQjFh2jBSYaBJ2GHbxtOXOxHDXnyCb39+qso+mm
	 a1PZXi+2VELOZgi3r9vK6G22jChH+nPRz793u95On20Rufdoji9WPGZAm5pKtkxm5gvDB
	 0cp825FlfQk6T+F6wP52GFyzEczBobYQvkxbXf+KwsDybpVIfVaWP4mU1Ul+tmPmwqzaF
	 3x1X7GGnp+odpZ8lTT+tR4jn8hLI1+UOtHrYmikKfs1N1N694GPBFvKay8BcVeq6JHCc1
	 UjUWbR2N8EwiwdiXCHy8mgACEaXhCTlqom1svxQA7MSECljXnIpbOBf5HqgKDkM3P2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ThqVGsDKXe0CiBAwH8FG6ESMji0TxytJ3X3k96EcAlU=;
	b=eoHe3vVmk85TAy7QbSd1PVb7fNWBBmL/XvqZtO0LpA0xqBsfkKqYGAlm062YRQQnc/8Y
	 hLlnOqAoCCSqrv2k/hnl+lVYZ+18d9xC3XSxhfIfD1WdtYjhfv4qZGnGqno9gDeQ9vTyt
	 Uoq9qWbKnCVBHOIQJP4u3fm+uz81vSyx+Hlx4SzQdEDoh6R+7Ppdu0/fFKp1g1qs6CXld
	 nm9zFA5aY/bBo1JYTlihDia5lqDhsDJUpgm5eZ2uTjvCfRm/wOHoegYQS4i3ZKvq0ldMn
	 wWBde5MqpMRmU0I32xiSE5F56t+wI+YDzBqqWzgPUTNVrf0lpdVf4G1l2rImTtWO4Jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ceIClvCF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796917091;
	bh=ThqVGsDKXe0CiBAwH8FG6ESMji0TxytJ3X3k96EcAlU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dno28EGk18YQtC0L9Cgn37vOc5MhIZbt7/ibnJIYyoQsU3aIvL6CFwAaBkkKnnxNl
	 i0RY9Xrp5xTnAb6Fp/udFFj+KhI2bMGgBnEVuHPDSLi8oF1ALx9iLdvMxY3lJrQX6C
	 0G6ZoJjIRn619YCzM5LUrjMSPgcQvqw1H9TzhNjHIKaGK1xfta+1L3D+RY1tS9HseX
	 WsSBm36ynhPBFUOmgkAiogW+XtR6hZh4dw/FafCQXUoLH8Iy++gw+cZ9RAarXD0Io9
	 AxLU+A82/bqGqCecBBmyI9qVpPnVtv1NarYbYLf51Ut++SFY7VRb2ukxNxOhQOIzXH
	 JBDsCgjxcFV+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FEBC40417;
	Thu, 10 Dec 2026 15:38:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B274D36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A45574029D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KEkII4cRgjb9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60A2740AFD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ceIClvCF
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 60A2740AFD
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgDcxdzFx6VShbgDcxXomT; Thu, 10 Dec 2026 16:38:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796917084; bh=xP3COMbhBpsi/ZNrvaFLej0S47wlsqGWs13OdibxGss=;
 h=From:To:Subject:Date:MIME-Version;
 b=ceIClvCF9Bd8Nh/f9lSSDwbHmDDOQThUDBVP4nFNrk2Yh/R3XGmj2/lK6psERlEtD
 DGCEplt1TN5w/H3kVlijcLmDphEqcn/fBBkRx/vz5Py+QqO/40VxDPyD6hgK8DXCiI
 uAMajx/7faBUTkL4/EpGo7J5qe8b/24i8QSfrFLn0sVd/GIH5h9nYSi9r32+sPGpdU
 7Q+g9NPorbZRnRFPtUBv+oJ1M9mna6E+L/WvyhLbFeFZnfmjTB1/v2dOsyDL3lo9hI
 M9PW13XVeTRpNBH3+iaDWKeSt3sDDsSUwY5Nzri34OrGJMncKwaace8hTiTkc4EWOH
 ODFR/R2nQfNPA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,
	Thomas Perale <thomas.perale@mind.be>
Date: Thu, 10 Dec 2026 16:38:03 +0100
Message-ID: <20261210153804.145379-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260107184620.93518-1-bernd@kuhls.net>
References: <20260107184620.93518-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKOKFiris9VT/aeMu1mGF/liUsikF3/ed/B0AY2BtstWrMZMwua956hhNlWomf03/O0yQyvW2To9VgMhWRpiAHxVnGXznz+rzDhaHQFiaeumB0alYmof
 W7BweouIoZbfrDoN/MOGlnWsP03rjCuqrra6YIhPQdK9byNEo8zPnwoowjHdfqYvpLpf4QPyUwVMrH79sjHUdvr6t/HET9YX6l0FW6VNJXP3KMglCmdTpUht
 gbU3TVMFn+g/FM1j0h5qWK7Ee0FMs8gBuIfdkjL1Ht6pAa4cx9wRjcU1b36VNFtC
Subject: Re: [Buildroot] [PATCH 1/1] package/resiprocate: disable "Log
 repository revision and branch"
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

[ Cc Thomas Perale, since I've also reviewed his "package/resiprocate:
  fix build without sox on the host" here, see below ]

On 07/01/26, Bernd Kuhls wrote:
> This code causes a build error when neither the package source nor the
> buildroot root directory contains .git/ as seen on the autobuilder:

Since this patch was sent, resiprocate has been bumped to 1.14.0
(commit 4a6801a365). In 1.14.0 the default of the option depends on the
package source directory only:

  if (EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/.git)
      set(ENABLE_LOG_REPOSITORY_DETAILS_DEFAULT ON)
  else ()
      set(ENABLE_LOG_REPOSITORY_DETAILS_DEFAULT OFF)
  endif ()

so with the github tarball it is already OFF, and the autobuilder
failure is gone.

> +	-DENABLE_LOG_REPOSITORY_DETAILS=OFF \

The change is still useful though. I've build-tested it inside
utils/docker-run, after turning the extracted source directory into a
git repository (as happens with a git download or an override source
dir):
- without your patch, config.h gets
  RESIPROCATE_GIT_ID "d1383146..." and RESIPROCATE_BRANCH_NAME
  "master", and the hash ends up in librutil-1.14.so;
- with your patch, both stay #undef and no hash is in the binaries.

So please reword the commit log: it no longer fixes a build failure,
it keeps the build reproducible when the source dir is a git tree.

With the commit log updated:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

About Thomas' patch [1], needed to test this one, since master fails
to configure resiprocate on any host without sox:

  CMake Error at media/samples/CMakeLists.txt:9 (message):
    The sox utility cannot be found.

The fix (-DBUILD_MEDIA=OFF) is right: upstream c76b5b4247fb split
BUILD_MEDIA out of BUILD_RECON, enabled by default, and Buildroot
already sets -DBUILD_RECON=OFF, so this restores the behaviour before
the bump, where libresipmedia was not built. Note that regenerating the
samples also needs xxd, which the reference image doesn't have either.
Tested inside utils/docker-run: master fails as above, master + [1]
builds (x86_64 glibc). Some nits on the commit log: Buildroot commit
logs don't use markdown code fences, "splitted" -> "split",
"result" -> "results", "fix" -> "fixes", and the commit should be
referenced as 4a6801a365 ("package/resiprocate: security bump version
to 1.14.0"). With that:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
(for [1])

Note also that in the reference image (Debian 12, CMake 3.25.1) CMake
crashes while configuring resiprocate, before reaching the sox check
(CMake bug #24295, fixed in 3.25.2). I've sent a fix for that [2].
Both tests above were run with it applied.

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261106163259.832314-1-thomas.perale@mind.be/
[2] https://lore.kernel.org/buildroot/20261210153702.93862-1-giulio.benetti@benettiengineering.com/

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
