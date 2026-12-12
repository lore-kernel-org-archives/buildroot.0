Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C17606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WwwiIvcb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hFDiLYnh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 903C340C5C;
	Sat, 12 Dec 2026 15:32:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qh8FoaPm3PR0; Sat, 12 Dec 2026 15:32:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F43940BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089539;
	b=kMvLTAuONRzF6y2TiE/HgiJnJCZB/YWJPrgaFi0W5UqJaoArNChaH/8mjuP9pcQ/oqLp
	 b60NBwGsQfQgYj/WKj4LQHVI6rgivbJ43mZ91tW+iT7KrJaZ7gLLMpMWhzlxz4gJlaiOY
	 YAHS8BN8fN8/rZ7pGVX3k2w0fcdrYrgSf/BqSeqihQDnUOu6iPRexQtpftCWRina4ljX2
	 rEniLO16fB+VujcaIo6Je7PTKspK2569WaV6QYE9WIJANni3i3C4JTjdqfZk3r+iGn5CB
	 oDP/SQK7pkzV1wq9NvMlVbaMesKzU6kfnjlF1ccD4LO/TUVHtTkJAUBjdHUM978mFxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Yqw3Zj8W1bX3Zj5gvZGDuR870riUDywZ11C0tqUKJ9U=;
	b=MEN/xEHuR6pUdxke1AloRaKRH5iXBWPdXAtB7Jl0e64Vr+yXPedP6XqVLcPmUGcNZPjv
	 AGOGd91QPWEF84j7f324DFB7wtJgktHx/EPJh/zJZdJ1jaOrL+1tdUoXzSoysmmIntfH2
	 YgXbE+ZQl+eDB6eF0Ijykg9Q2Vrq7HkE6ma4G/smfDjA7NUICEGYYgwG1femO1s1/OKnF
	 r+WS4BkE777bEq7DlNrJafCh1z8xlWLSfenbSMUVZdjxNX6tIjdmpbtXRtjgEtrXbl07s
	 S9/4A6SX2gWKGvcnGMjXfOXBN2pmiEJNxqu3L/9weppvPU0CzUJWL6bgzl3bhBizXMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089539;
	bh=Yqw3Zj8W1bX3Zj5gvZGDuR870riUDywZ11C0tqUKJ9U=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WwwiIvcbvnDaciB0ya+9PXEOwAEDTVCNZPfqGwLExR/r/LWbUnowarzMCLqVxfJHm
	 2m7QZBKo8QFyh/jxmVl4Edr2aFEN4STpb84qZR6DbO9AT0VC46b7eRlNEA1WAJpS32
	 5Vx3sIdwkJq82dxHBeNsP+urIUzwbIydRj/DmbxZugsSsSIW6yCGy9/y2457YtLlyo
	 yDrPnwDs2c1GD5ooDXrzlOXwM+h/Q4AceVFFdOI88l1MOMDz3t/OqoLYXHxJeIX+GE
	 ezfeZiuS4bhsA/7uSfl0R/moOkGD+JWXCoYyY2XaOa2+00icmkwKqVdfv5P+MrXjN6
	 qQg1YEtch32Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F43940BC4;
	Sat, 12 Dec 2026 15:32:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11459778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBE068110C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XuTaMHl3c1Ol for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA753810C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hFDiLYnh
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA753810C7
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP52xcHUdiOfWcP53xn9QY; Sat, 12 Dec 2026 16:32:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089533; bh=MaihrfgIXBUpsyP/fLjm2bDCtED12/GLzKfM1o71S9c=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=hFDiLYnhLK8DKcwV2tewDFYeLDTacHQVcUBPTJl1kuiGtc3jOeI5y+g9Se3Q/2FaY
 yGQf4F5sY5v+PKmRaEIQfyPTDc3c9XlH/OT5/MTgYVCzvVDFwVsazE7o+2Iz0q5TLE
 9a8/rrkUfU8rOOzmfR5dwDAZjDwLjmZH+IR9GJ3rVWDNBaFVCejihY2V6f0cSoGUBo
 VpO2NQuRLipB/KNK4LVdyUbpn7h/mdNgXNv7MLWXqz6w7Xb9VHAb7geCXlw9PaMXyp
 eTkgrxDhFEMbiGGDup3EZHdtfciTDo1egT3cL+HimSfRE7Bxa/PplHrWmHh45/7wB/
 aAMXrniz9QhQA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: vkrawiec <victor.krawiec@arturia.com>
Cc: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:32:12 +0100
Message-ID: <20261212153212.1590811-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250121152031.61571-1-victor.krawiec@arturia.com>
References: <20250121152031.61571-1-victor.krawiec@arturia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFE2MW+zT6N983EaT3uELIBXtGkT4RRPB6zPkRGkY2+MWGxjT/Jf3jXWRCYG/1oUXPWhlk7PHtyMyAesC2ubT3H5kV6lAZztkZ/ysR6dNmIOl4e7W5zt
 0RViFMve/CbufGwaViBgdJJc6YMnyqj1m7/WlrHjeN9A8z0IWCzwV99Ic9rNA4yENG/BqcRHpKOdxcdl4VVQjiy9pXb8L0BlVRVG+VT1Bd3awsyAzdHrtYrC
 Sn9GvGPAsGEEhIJOt0IL3+1vBOhRYNMdns5pDZo6QAM=
Subject: Re: [Buildroot] [PATCH 1/1] package/mold: add new package host-mold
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

Hi Victor,

On 21/01/25 16:20, vkrawiec wrote:
> Signed-off-by: vkrawiec <victor.krawiec@arturia.com>

Please use your real name in the Signed-off-by (and in the git author).

The subject should be "package/mold: new host package", and the commit
log should be wrapped at about 72 columns.

> +	  mold aims to enhance developer productivity by minimizing build time, particularly in rapid debug-edit-rebuild cycles.

check-package warns about this line:
package/mold/Config.in.host:6: help text: <tab><2 spaces><62 chars>.
The previous line is also missing its final period.

> +$(eval $(host-cmake-package))

mold's CMakeLists.txt looks for zlib (find_package), BLAKE3
(find_package) and zstd (check_include_file on zstd.h) on the build host
first, and only falls back to the bundled copies when they aren't
found. So the result depends on what is installed on the host. (In
the reference CI image it used the bundled copies; the binary only
links libstdc++, libm, libgcc_s and libc.) Passing
-DMOLD_MOSTLY_STATIC=ON forces the bundled zlib, zstd and BLAKE3, which
seems the simplest fix for a host tool. Otherwise, add host-zlib and
host-zstd to HOST_MOLD_DEPENDENCIES and check that they are the ones
actually picked up. (TBB and mimalloc already default to the bundled
copies.)

> +	ln -sfr $(HOST_DIR)/bin/mold $(HOST_DIR)/$(GNU_TARGET_NAME)/bin/ld.mold

mold's install step already creates bin/ld.mold (and libexec/mold/ld),
and $(HOST_DIR)/bin is in the PATH seen by the cross-compiler. I tested
on current master with utils/test-pkg: host-mold builds on the whole
default toolchain set. I then linked a hello world with the
bootlin-armv7-glibc external toolchain using -fuse-ld=mold. gcc found
mold the same way with and without these two symlinks, so they don't
seem to be needed. Did you hit a case where they were (internal
toolchain?)? Please explain in the commit log how this was tested.

That same link failed, though:

  mold: fatal: .../libgcc_s_asneeded.so:3: INPUT ( AS_NEEDED ( -lgcc_s ) )
  ^ library not found: AS_NEEDED

The bootlin bleeding-edge toolchains now use GCC 16, which ships this
linker script, and mold 2.36.0 can't parse it. With an older toolchain
(bootlin-aarch64-glibc-old, GCC 6.3) linking works, using
-B$(HOST_DIR)/libexec/mold because -fuse-ld=mold only exists since GCC
12.1. Please bump to the latest mold release and check that it handles
GCC 16 toolchains. A note in the help text about -fuse-ld=mold needing
GCC >= 12.1 (or -B.../libexec/mold otherwise) would also help users.

Please also add a DEVELOPERS entry.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
