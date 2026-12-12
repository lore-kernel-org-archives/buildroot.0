Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A47606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 04:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ED85/1qk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0G/TvWJW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74F186067E;
	Sat, 12 Dec 2026 04:30:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Cc4XyksTNLR; Sat, 12 Dec 2026 04:30:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1FBF60AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797049800;
	b=muXKh/p4t0kb4dx+wZ7JQJeZGcbc80Y7sf7Zzu+R9Zj27jVLdyZxVasSA1ekZD35iJZ6
	 gO3kKnIyBFraQM04G2vpLpFQdpziQBaOQnAlPLH7aFnxFSe7XYiifzYhmaDPQz6ajeyQ4
	 lKDB+vcjt2ywm5HO5cQA3Y3zThv6lOhoOY8U2pt/bLtX6R2pXtOR0nRa9fMNWdSnC0wOp
	 fcKx+GG5vqRX5A7I1gWucYS6d64ypocL3YjqT8pSfekJsCPvEYPZgu06+F4YqRV8GUQ8u
	 akeQTwPxDMflsrmESz5g2xVkD15JEszllgmsrvYvcL7IBuPfwCzZXa++reP3kdq1qFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797049800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KgNmrAlw6lRHhvMAzkBK2npLVazL12F/qx2ksSFNKXU=;
	b=USI/4b23sZuKxG9OkkGfYuzTGTSwfCluF5TS1JDhdpYLxOjJ/dGlTYBdLGXRKPqtwyU+
	 snMCpa7uG2If/Z7kKRiYelxbV84tFP1J2Uvu4YKyf2xplclNza4xrXCYM/LCc+qtasLUL
	 fDBozEo3Z8rQAL4b9ZhNb0dnNFk9ZWU/XrCp5kS4U/Lg/XZQYlQuoeHK25MKqLuAWOLkJ
	 entqAiJW8WItu0SM6LH48tqLJR2fSpvgubAbw4dtctChfgmzwA67O5z096ZnUgWEJvJEL
	 G3VejVPFQnb8VI1HiVVZ0hlgOGQHRM1MdF5o8XFVNPIPkgYU71KoIoE058XCnzcQwqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797049800;
	bh=KgNmrAlw6lRHhvMAzkBK2npLVazL12F/qx2ksSFNKXU=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ED85/1qk1pBnfLPxzXX4QInw9Rprjur9ibCaJEiXsu2/AsRrR/LZLiNkXn5ITWn01
	 my0zhjlhuRJ1L5eDGEAH1skfMtBvwi5EKjVe8A2/lZo8YKiS7WZxHUNWTkPbsZsRm8
	 7RMGCkMd03ZtcJ6TFG/UY0H/+H3GtYoYrWQPTIyYO7E80oIavt8RnPlFYAHgAcw94U
	 IpRDGKCP8mvAfRTfBtjqfXSoe0wezV1d7dHh5EoeW1Bj7Lri+BscG7KIq5/7NL+Xzo
	 FW9TL0z0nYQIv3Sm9iAiyiwviu9kShxvJczZxyi4xm1OVo2rPPv1PKFgipvi5QdDS7
	 w6YNZbfSClzQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1FBF60AC9;
	Sat, 12 Dec 2026 04:29:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EAD1372
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 04:29:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 647F840173
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 04:29:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f5pZuKgpmLlm for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 04:29:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9D96F4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=0G/TvWJW
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9D96F4007C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 04:29:56 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a358881793so945212f8f.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 20:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797049794; x=1797654594; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uQflgwhlPrzLrE2SWxkcJg9ruSIGMHz/nYFXABlSVCQ=;
 b=0G/TvWJWgh/Vu2KASerGowBsZQXHShFF/nFL2xuIvqwW6J+TDSideuQz0MqA2jzScQ
 sSoJEhamna3+OKNs7av/ZgzX4QmfZ9zWP4Dk/q0rZ3GU6ZcTyHawnik9+XA8nw8aoeAi
 h9CNwX3XIcC7hiJpXbR0KyMdx8XlKJ9IJQu1w+o9cLp6QYSWiWS2OMLHcHCWNi8+BF+D
 smZewar1GXblv/qJXQhDBKbPmeSoYcJurf8P63l8ISWeNCkg9Nt4s5vXzTSSgEdSCply
 JnZUcULlEyHKG7bcqp0EF3wAuGd+gO0w2jAVIdaOsDaBc41AEV5WRhhL9FDSYZCAJumY
 DAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797049794; x=1797654594;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uQflgwhlPrzLrE2SWxkcJg9ruSIGMHz/nYFXABlSVCQ=;
 b=nS7M7jTcNvLqTOsjEvtIf9+zvRyRmqO/PxjQLxKoRYTpwssYoE0OSFTHxrKcfTm/JG
 ZVJxPBw9SVTqbUKSgAGzfhXHF3TUEFVOD781x/1yEUolE754ZE2Ub6xQ0KOXqesqtJeA
 tUAqykTb8Nm8Z9KQ1ndhQK8yBIQqXTmtCKL38+lpU7UZGVpXuQ9g5lt+oBOLMP1UjSOj
 pOF68BaPAqfImK7Le7IqDVQMJh4us+F8YwNkz7iMhqRwXQSh7MUa0kdJ5mM3yw6xdRwR
 vIYpkJNnUhzM31iEJrPLX3KdfQKpAy0z8NToFA740HO0Q/5+6wfCsS25ODLdaO1OjYyr
 Xf2A==
X-Gm-Message-State: AB4q+uG6uume1GLxLcpnqjWjb1F9kIQzz+/99uGmogezvK3DF942xB5w
 /o9h32J0XnTgoy5ag9kDGk/bSqZw4k5OGmO9yuQ1GRAITygb48tQCXRsXn5OqIR+
X-Gm-Gg: AZFdTZe0W87o+iWZuT0OZ/+Ai/nE08AHMtwXmZNmHGHRqjl8EZ5Pofw+YD8LfNhJniO
 FCj3YogmUT+ZxAYzy1aHd05tIbYxR9EUHKALlRqWnaW5E+MtYoyiwbVkglgE7cmom8c+YjsM1nS
 yfO6aDd+2E5XV+sSAofST8ASQMzN2TNiyF3uav7U23NEVV9SAEc9rkMn62FjTYYlEMjchtcf3SR
 Hz4E9RjnX0Gjj8uF4yG58bLigN9ZutI+SIB9Uqd/P+gv/6kN+AbxhanALVHU8nUGvircHydsXkZ
 ykCIJrnf0RwAc9aRVu/RIfvLKBnzsB11GYdv906/SW2LcrtOFPtlE2jhwviPXtm2ovRtJ/+mJMB
 CT/jNjAhtXBObrOdU1AZtYaNXCU4ld4KTh5GGmI48VERT72ga3uvjUaEJqbnlK/hxtNFOaesuv+
 alKBp0Oo3a0HIWX5Wxl1/tQUXqt2q8PQeCrw1ZDAzJ32V/It0zPfskFAJyY2+ezBVR733JoTteK
 Csyf9f2WRUWA8H2iSFZA0GyBcZBiSoC8yiZTaKw/nsF+8EXpL0b17w2Fnvn22UiNPFP+nGJno2d
 2SqaXHT/oeIWsQOJJzl2pPA9NNln1DFl
X-Received: by 2002:a5d:5f49:0:b0:4b7:760c:70db with SMTP id
 ffacd0b85a97d-4e4e25a8dc6mr1047040f8f.4.1797049794301; 
 Fri, 11 Dec 2026 20:29:54 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b366csm10348698f8f.16.2026.12.11.20.29.53
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 20:29:53 -0800 (PST)
Message-ID: <6b1ccdc1.4499076d.ec6dd.6fa3@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sat, 12 Dec 2026 04:29:53 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-11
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-11
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  | 18  |  0  | 25  |
  2026.08.x  |  6  |  8  |  0  | 14  |
  2026.11.x  |  2  |  2  |  0  |  4  |
    master   | 35  | 61  |  0  | 96  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 7 
                 glibmm-2.76.0 | 3 
                   linux-7.3.8 | 3 
                bpftool-v7.5.0 | 2 
        edk2-edk2-stable202608 | 2 
             host-libbpf-1.6.2 | 2 
    host-mender-artifact-4.4.2 | 2 
         libcamera-apps-1.14.0 | 2 
raw2rgbpnm-f28b903ca63b4c22... | 2 
           uboot-tools-2026.07 | 2 
                    bat-0.26.1 | 1 
               binutils-2.46.1 | 1 
                  chawan-0.5.2 | 1 
         cloudflared-2026.10.4 | 1 
                cryptopp-8.9.0 | 1 
             dahdi-linux-3.3.0 | 1 
                drogon-v1.9.14 | 1 
firmware-utils-c42a3bc53da8... | 1 
          host-xfsprogs-6.19.0 | 1 
                  hwloc-2.12.2 | 1 
            libargon2-20190702 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                  libgta-1.2.1 | 1 
                libmad-0.15.1b | 1 
                 libsepol-3.10 | 1 
                  libva-2.24.1 | 1 
                 linux-6.18.67 | 1 
                 linux-6.6.164 | 1 
               linux-pam-1.7.4 | 1 
              llama-cpp-b10702 | 1 
                  lldpd-1.0.22 | 1 
           oath-toolkit-2.6.14 | 1 
             open62541-v1.5.10 | 1 
             parsec-tool-0.7.0 | 1 
                   perl-5.44.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
                rdma-core-62.0 | 1 
            resiprocate-1.14.0 | 1 
           sane-backends-1.4.0 | 1 
                    sbctl-0.18 | 1 
sunxi-cedarx-b8f52d913f7372... | 1 
                      tar-1.35 | 1 
trinity-v1.9-82-g294c465226... | 1 
                 uclibc-1.0.60 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   armeb     |           bat-0.26.1           | NOK | https://autobuild.buildroot.org/results/f0a589a12af60592e115df6cf16101e5de688130 |     
  aarch64    |        binutils-2.46.1         | NOK | https://autobuild.buildroot.org/results/51f035ceb34aa2178d5bfadc9607fb5f0d5dec8e |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/8a303689650042b94ab0162142c12f42128f169a |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/2c1d8bfdaf6cccdc00c40006e73389b681e3dab1 |     
  aarch64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/1d87fa90e836fcbd99f91ecc290b7aa13b5c5a6e |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/e8a4838e544fb8544d31dd92b0c7a86228c3a77d |     
  mips64el   |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/7b087b5ce482b8b4c9121a9cc818f84ecbf9c209 |     
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/a22b034d2a520154e1c5380dc4228d8bcf21c76b | ORPH
  mips64el   |         drogon-v1.9.14         | NOK | https://autobuild.buildroot.org/results/475fbbb407a5c9e90c49a1142af2e927c8c00045 |     
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/4e5adc2d228f22906114adf15407c2fe2b3c806f |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/4f138b895ae74002cbacb7d30e93eaa11d228044 |     
  aarch64    | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/9adfa68c3331c55611f6939aaf7a25146d15a846 |     
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/021631a1744bf63864ba34a622a5df2573c471cb |     
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/f1cbe31862efb84623b92b62151ff5e496d079fe |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/851bc2929adb9826de57cb0ddaa2d094648834a9 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/5faa1087fec6a8c27dd80bdf46ccb27ed6be5b4f |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/be662e4b69b7bcc3c6528725a859260de1b25b97 |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/269ec8751b3ba7e04a6dd88bc98c62b861ce0754 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/86e3ed0cbd660c4d8a7c153b8aa8cd0e829b4b1d |     
    arm      |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/53796a1a9adc652c25328a1d403fdb863e80c755 | ORPH
   x86_64    |          hwloc-2.12.2          | NOK | https://autobuild.buildroot.org/results/c0a549821f7e79fb982ea18f1c6e57f81bda7c79 |     
loongarch64  |       libargon2-20190702       | NOK | https://autobuild.buildroot.org/results/9243d10d0b326d26a88b99682085b5658c6296f6 |     
powerpc64le  |     libcamera-apps-1.14.0      | NOK | https://autobuild.buildroot.org/results/ead6fa3254060017d4190d70e063e90b81ea9db6 |     
microblazeel |     libcamera-apps-1.14.0      | NOK | https://autobuild.buildroot.org/results/8adf77a1ccaf4e22d3a7c9e0e65b73c435c1a2aa |     
powerpc64le  | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/640946836fe2421e9be4a5602cd583021af9a32f | ORPH
    arm      |          libgta-1.2.1          | NOK | https://autobuild.buildroot.org/results/9af98146005f5839f79b32ff37fbf6851e95f56f |     
    arm      |         libmad-0.15.1b         | NOK | https://autobuild.buildroot.org/results/456b6c852b46f2ade9c53b2bcbe26e461e3f5d1f | ORPH
   xtensa    |         libsepol-3.10          | NOK | https://autobuild.buildroot.org/results/906b204e87e496dbe2b1481c312a404cfbac1f99 |     
 aarch64_be  |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/ce1cb44668359b7c6003bbb5387070a95b530020 |     
loongarch64  |         linux-6.18.67          | NOK | https://autobuild.buildroot.org/results/16e44d4a277a7e9df6754bdf93740884fe4f1be7 | ORPH
   x86_64    |         linux-6.6.164          | NOK | https://autobuild.buildroot.org/results/e395be7e2d87f34951d4afd178e3a1e9eb0fa2d8 | ORPH
powerpc64le  |          linux-7.3.8           | NOK | https://autobuild.buildroot.org/results/1700c06d95ba518aab6c53a75a6f9fb25e72f5f3 | ORPH
    arm      |          linux-7.3.8           | NOK | https://autobuild.buildroot.org/results/ecb47ef7772f4ad8215c212fbbddbaedba9e9b5a | ORPH
   x86_64    |          linux-7.3.8           | NOK | https://autobuild.buildroot.org/results/1da877a33359a2ed03c54f8ac3e1b81c7394e395 | ORPH
    arm      |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/18eec9d5194a8248243227d0d5c7f02926faeab4 | ORPH
powerpc64le  |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/91aedbdc314806641224caca0ae5fc5bae293f27 |     
   s390x     |          lldpd-1.0.22          | NOK | https://autobuild.buildroot.org/results/e55253004b8ab1a6499c7ad8c13cfb7a7cdd4482 | ORPH
powerpc64le  |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/3f6bb71fdb421319c320433494b238697b6ae354 |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/08ddb7fda14a1df197cc7ac3f89ad7f366ff988c | ORPH
    arm      |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/5db32035d79d5ae76a2b48cc6c799ce6e4eccccb |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/b9d3f76d5368c82003c9ac4b552546b2d24451d2 |     
   x86_64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/52fd516bdc93ebd197f689e4afcb9221055c987e |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/ce3ccdeaaf9c339e928dd7bce6a1d5087e83fb2e |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/3b3c998d310f7f321ea89ff866d9d476a09bea8f |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/fe71fe0bf555ce79500d9e02efa5a2c54aef77a7 |     
powerpc64le  |       resiprocate-1.14.0       | NOK | https://autobuild.buildroot.org/results/04f5155f3c685ad5e58983718d208935fd0fe04f | ORPH
  mips64el   |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/2328084f96ead4d74ca8c5c99bc9ea2bc3dd3ae0 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/e9275ce2a2f756b41b59c7a737167bb55936ace1 | ORPH
    arm      | sunxi-cedarx-b8f52d913f7372... | NOK | https://autobuild.buildroot.org/results/f32d31491e2c3c5098744d6be8a36caa4a8f5e2f | ORPH
    i686     |            tar-1.35            | NOK | https://autobuild.buildroot.org/results/dc280d7eb2bf10cba6337f3ed04c3512db0421e5 | ORPH
   x86_64    | trinity-v1.9-82-g294c465226... | NOK | https://autobuild.buildroot.org/results/6e716a8b24eef8a57c707a2302e173ab69d7c156 | ORPH
   x86_64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/4a62fefe96aca95e516e2fe060e20f975a0cd25b | ORPH
    i686     |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/1fbd5b3180848dfef50f74cfe8418e794e597bee | ORPH
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/f50bf1caf43d8c901ece78b0efdbe3dda812f487 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/b28f0f9daa9e583f1402378d5ec92beca9c73d5f |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/933b232cbd6cc1c6e4d1e3aabb898aab3ad286fc |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/8aba0da913688a0774b08515ad8f0767f32492f1 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/82082f47dd290f1a576946346e97875c1a8d1e5f |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/ee2c279ddf9df025df25db00071a630fc4ecd87c |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/007ecea49843b620bc313ba08c6830205817f236 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/6478d4c4800e8c7e8664423bd17ee84eb343d883 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                    ne10-1.2.1 | 1 
                rdma-core-62.0 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/d05fb4dc6b43c8d2bb7af9edbdf4dc94f49bfc2b |     
    arm      |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/0e35ce980258e592c122bc6bf6221e5c0336c550 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

              host-rust-1.97.1 | 2 
            gdk-pixbuf-2.42.12 | 1 
      libabseil-cpp-20260107.1 | 1 
        ltp-testsuite-20260529 | 1 
rtl8192eu-9664b2bfc4bcba55c... | 1 
                    sbctl-0.18 | 1 
                    szip-2.1.1 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/b1be7457c9f6c675f93daed37ad36836880657c0 | ORPH
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/abca6b228a51c01f99253a747f45b09fc2e58a7c |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/7bf78ca7daba7b7d5ee07a957400733a8c60f17e |     
    i686     |    libabseil-cpp-20260107.1    | NOK | https://autobuild.buildroot.org/results/8bfd02698e4280ee440430a819489ad2346819f0 |     
    i686     |     ltp-testsuite-20260529     | NOK | https://autobuild.buildroot.org/results/4cff71e8d00ab3bf37e773b0d392df2a1de9f3ae |     
  aarch64    | rtl8192eu-9664b2bfc4bcba55c... | NOK | https://autobuild.buildroot.org/results/6c697d235fe5bbba791b3acbf65805ddf379f165 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/86c4592901f60caccd8074e32f30b2cd9163c621 | ORPH
    arm      |           szip-2.1.1           | NOK | https://autobuild.buildroot.org/results/33e9ba3a48fdcb869f9aa97b3f2ab8dbd58c4a18 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 3 
                  mender-3.5.3 | 3 
                       unknown | 3 
              fftw-quad-3.3.10 | 1 
              host-rust-1.82.0 | 1 
 host-softether-4.30-9700-beta | 1 
                   libcap-2.73 | 1 
                 libgee-0.20.6 | 1 
                  libva-2.22.0 | 1 
                linux-6.12.119 | 1 
                    qemu-9.2.0 | 1 
             superiotool-24.05 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/5f4e391854a53057a12cf947b8f29cc3c610b1a2 | ORPH
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/fc73d5727ace5c2810a5ae75d830e3e94a0734c4 |     
  aarch64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/699b394eb9200bfd9f6ac8ce19800148f30857ca |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/3577481dae7bf1b660a7aee135d2145f725111ad |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/aae3e8191a79e6b7113494f5cbe6ccaa76d005f9 |     
    i686     | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/0610ca21457939d4f9835507f60daee05c86be82 |     
    arc      |          libcap-2.73           | NOK | https://autobuild.buildroot.org/results/1aec55b776e5313c959deaa7f79616aa5c546e10 |     
    i686     |         libgee-0.20.6          | NOK | https://autobuild.buildroot.org/results/7c4812089bfc792ebb0570b0c876f7ed24b47f9a |     
  aarch64    |          libva-2.22.0          | NOK | https://autobuild.buildroot.org/results/e0069790c22b5b77c315e191b4b0ad859b5a9c3e |     
    i686     |         linux-6.12.119         | NOK | https://autobuild.buildroot.org/results/244b463b6a1db8b9e3a4babb4db6221db07e3ae5 | ORPH
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/ab02fb4bb422d276538d966a90593170f30dceed |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/99f90941c73d9fd638281ccc2d0714f2b9457e27 |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/c70bbe45480993a02a6d68cef363998f7501202e |     
  aarch64    |           qemu-9.2.0           | NOK | https://autobuild.buildroot.org/results/f82f10490d89106e2fa03bdd925609028f6a8f25 |     
   x86_64    |       superiotool-24.05        | NOK | https://autobuild.buildroot.org/results/3bc956b9b155d49d1de7ae653179704fe115a81a |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/bfa9a46dc637192156708ee5f4514b87a75e9a40 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/62b7ec0cabbf0677d8ef2a825a880f2a76265c05 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/764a73fd33580c80ea41685bc50e27d9143e37f8 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
