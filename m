Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7FB606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 04:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CF/SPxYj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvjjRz9v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 999C040742;
	Sun, 13 Dec 2026 04:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XhqDA68PKtqq; Sun, 13 Dec 2026 04:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E9EA40631
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797136096;
	b=IYTyR8VCjVfB77yS1kM+hzw3EmQrEdY/F4H2mlmdzhr2wYsaIipyr2DxL6J25v1DtdT+
	 hXxsNF8ZFM3jXvw8cpHK2vdUIDtdZWbkStiilBIG+GlMsLbBgCh/n2FVWEmmtTVfFx1h8
	 r3dLUzgW/Q8EveWfk2lD7zymfcP1N1K5NNfazVHSsDLF7CVm3/irALsWlQ4WLK7a6oncd
	 KTMC44WGpm4WAG/Eu/RMXF4dyUmvDObD2VQeLfBSJS4U7J3+UZTeCo7BlVm0Q1Vl8Jbbz
	 s+zkCTCiOjCcQNaoPjXFxpcU6EAg65nalSIMrrrCHl62nvt8aGi+nQCQFY2uNsytlIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797136096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=o8wVCUH5na+t5LGTEAfwQJKDd1R/Whju6Shi/fiehnY=;
	b=inKC8tNPyBsrV2bPR5xtKyI6zJNvWiJKLquG535gFRXiaH0Lie8qj0R43vUvWBJXPyYO
	 MMQtqxnEwnFDnMNsomxZihNRvZ5TSJ5CfeYydqju52ZCElU3D3eY9RFwYKDCIjCjxZ0og
	 6fYt+8CaYx6GBpJWeYc4PSXlEiF9kkgPZTSjPKvpu0OqQ+gW2PtHg6RFok1f+AQm+sBoG
	 YtT5IDfaumoBkvOFc6XH+bTa7PkcWR+pJ/XV9cw7Vj3MP8ckg4/mVYAlPcLn2eI+2eDqD
	 e9IF3LfrIwbYrzmvvxLVdwN+8r8qX2BczEq2e4k5uaLqh+Lj4mKTYeIhgggNqi8mDGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797136096;
	bh=o8wVCUH5na+t5LGTEAfwQJKDd1R/Whju6Shi/fiehnY=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CF/SPxYj9oFgkOgpFXorUT4Lh+fAas2VT9ESXvvjFK7H4VR+NE0biIKHXZC5Jg9KF
	 J/IKxTIEAn0TbdMjLYewm+rxtfg0lTmMGKrKdH3vRvGzlqobJlBq33AYphMb251aHg
	 pYDmvzOQEx3s9RmsfYKdSHgkf5I3VsnJay3Rgm+qeX1cXsUbqPA/jfPsHRxZnhIokV
	 qznAtp7XM7y1L/fLlWKYH7CU6fG9RebesS9zXR58LPsyca2aSCwn3dwCMvi4VsiPmK
	 lLQ5P9zk1fx4Rw27e5ZdziL5TX+tS8vXsfGyXRQp9myqdtLiEnMJi0B2hPKf/Y4b87
	 xTiGDFLJ+S/vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E9EA40631;
	Sun, 13 Dec 2026 04:28:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F1492DF
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 04:28:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 90BBD80CDF
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 04:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UofzOcqhlz5g for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 04:28:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC8E580C95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=rvjjRz9v
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC8E580C95
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 04:28:12 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so5667785e9.0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797136091; x=1797740891; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BEfxh2lOaCGeQk8YMKgrI+OtOWQqgqSBru44B1OLRAE=;
 b=rvjjRz9vEPfhGewJ750dee6UHcbSVeIdMZ/HkTZMrDuUBb/4Y9cMgx3Jd2tsWAA4X4
 HCSgdXfnUaUy3Fx31yBLoMLINApXeRgUr5NEXkG3JJvxBIgAdn3k3wX2BPGkeh8d8/EJ
 Vge4TwZ+w+x2a4nlxEVG6pA0j0kcpc0BW8eL+iwNOeEMsN/bzYJqheoX2X0YvP+LiruR
 q1dL6dhbnuu9qDYW8Uq04GhM+1EQa6o1hrew3d4yxuApR6oYRU9I1CZVWm2lQpJdNdF2
 VJf+8PSBv22wBu/kEkgsB9WhbWCqRlofQeOKUmBAx+EhdvNhCW9xfyd3B+dLI42LtwZy
 RW3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797136091; x=1797740891;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BEfxh2lOaCGeQk8YMKgrI+OtOWQqgqSBru44B1OLRAE=;
 b=eQ1p3Ch2HocKPNc2IuA3PtbPEAx4dUkfgkhikOunRaagFkybg9/74R268pmKx7hgv8
 ZkMlynGEAeZMMlWj561ahvKAwWhxU9MW3UqXSNr8hMaI6xBbsc0mD4SNht/hBEXBRZ2P
 ZYolMPU27TtON1FViRqJ8S75dxLAuUUm5QBrW/aBmite/G1BB4hW7RUU3lz1WF3iHIqZ
 Pb6rAk8STjDhWB8hGj+dJAi2UM98TiGn6+iQpHL+JAzWRxC2IyXG1xmzUIiCH2SlPnwu
 wqOPbbM6sFUh9fvX08q+DKNp8zQ3JsIPZjk9Ooy0eVzjTb7UlzrDxv0yDgLbjzhoB2Uf
 8rsw==
X-Gm-Message-State: APuU4Z9JxGYoAEmVjem6R2C4U10mE4PFkkpt8Yv9Lk/1X6jxxfGxZ5OA
 ljsWoGEVRJjCM6bSRKKHeSIj5jn6PXh9JRL3XPTB0TFX2C3vKyfsFxDJVhMPT4qT
X-Gm-Gg: AZFdTZedFf7l1JMSM2EXZpBDsp3Dm4/3fV+K+UNyakRJiH8s0CLVe9DZsbcLE5hlOKA
 YpRWzhZ0R3TC9Re2WaSSkjpc0PM/bFxqQgNH8xPvZRih90rnpM+X8wvUzwF+ntzKk8gTBw02Qqe
 0agjQB8WjF1PMDbihCgGL7YMJ5YDfJop0ZDsK/ldyIGg7onh2+IiRzFuptvcEqJOz/yTxaYEr8L
 kkjg7Ercek1PVENiY83dK0B2xauEyv6S8tePDWmxokMigCcap4rL3DZNfpdD/zW1jemUWhIuE5G
 HZEy6xCbRJoPtPqHNlqFeC6XDP4qDDV4IYk3ovM8DVjAayrQXLga55nqEIUtoj5lo5Hcyaxck4H
 Tps7hsBqNuEhMZXct/lS+SMTM9o5mZ9imEH6sVdA8sfVgkELhNRFybppP45XmdfdcaDYTbL0odQ
 LJsZxn1LpCsNSOmvk+Fm6UYc0PgLs3Qe0uQK5rOFKEi9nUUK55QQ2G7trEKiAWy7Ig1aV/MoRYO
 IRyx8DRHHn+QS9yNTvp/9v25KBCdUC+Q4qOz1PpvLaT3USRCgyEQafV47cDrRnwqL0VMzjeaboc
 thL6Ko/sA7xTZEcvVFttWez01FAiATSTnw==
X-Received: by 2002:a05:600c:46c4:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bc368d7003mr39811435e9.32.1797136090500; 
 Sat, 12 Dec 2026 20:28:10 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc906765b3sm30372535e9.3.2026.12.12.20.28.10
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 20:28:10 -0800 (PST)
Message-ID: <6b1e1eda.6e646790.3272a1.d42c@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sun, 13 Dec 2026 04:28:10 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-12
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-12
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 12  | 18  |  0  | 30  |
  2026.08.x  |  2  |  8  |  0  | 10  |
  2026.11.x  |  3  | 14  |  1  | 18  |
    master   | 29  | 67  |  1  | 97  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 9 
             parsec-tool-0.7.0 | 3 
               gocryptfs-2.3.2 | 2 
                 haproxy-3.4.9 | 2 
             host-libbpf-1.6.2 | 2 
    host-mender-artifact-4.4.2 | 2 
          host-xfsprogs-6.19.0 | 2 
                 lcdproc-0.5.9 | 2 
             libxmlsec1-1.3.13 | 2 
                 xenomai-3.2.5 | 2 
                     acl-2.4.0 | 1 
               aircrack-ng-1.7 | 1 
                    atf-0.27.0 | 1 
                  chawan-0.5.2 | 1 
                  delve-1.22.1 | 1 
        edk2-edk2-stable202608 | 1 
              fftw-quad-3.3.10 | 1 
             gtkiostream-1.8.0 | 1 
                 host-gdb-15.2 | 1 
       host-nodejs-src-22.23.5 | 1 
             host-rust-1.100.1 | 1 
httping-a1c5fdcf289cf7d1d82... | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
             igt-gpu-tools-2.6 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                  libks-2.0.11 | 1 
             libopenssl-3.5.10 | 1 
                 libv4l-1.32.0 | 1 
           libwebsockets-5.1.0 | 1 
                linux-5.10.276 | 1 
                   linux-7.3.8 | 1 
                   linux-tools | 1 
        ltp-testsuite-20260529 | 1 
                    lua-ev-1.5 | 1 
                    ne10-1.2.1 | 1 
                         pcre2 | 1 
                   perl-5.44.0 | 1 
          pkcs11-helper-1.31.0 | 1 
            python-iwlib-1.7.0 | 1 
       python-netifaces-0.11.0 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
                rdma-core-62.0 | 1 
                 rtl_433-25.12 | 1 
                 s6-rc-0.5.5.0 | 1 
                    sbctl-0.18 | 1 
             sema-linux-v4.4.5 | 1 
                 systemd-262.2 | 1 
                  tllist-1.1.0 | 1 
                 uclibc-1.0.60 | 1 
           virglrenderer-1.3.0 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/141c0421815f3150fc4f332418d60f049f587a2c |     
  aarch64    |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/3bb3d871c61764df9c62425ee33d37154c0da5ee |     
    i686     |           atf-0.27.0           | NOK | https://autobuild.buildroot.org/results/48359bf936721236de679eee75180007c83ac559 |     
powerpc64le  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/d701fcc1ba2d674e3a5d0aacf2b7c84e7410492d |     
    i686     |          delve-1.22.1          | NOK | https://autobuild.buildroot.org/results/286a9a8f34d150b5d77e87e4698d7b69aedd4d77 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/fec733cbdbc3af0d05e49c13987c69aec4a6a1b0 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/c4749674e9b2233e529281243f10083445b7dc8b | ORPH
   x86_64    |        gocryptfs-2.3.2         | NOK | https://autobuild.buildroot.org/results/7a01be4d05af7abde17bc78eb8f8af271805f133 |     
   x86_64    |        gocryptfs-2.3.2         | NOK | https://autobuild.buildroot.org/results/b8b194b51fbda9907a00b15900cd483848ad1910 |     
powerpc64le  |       gtkiostream-1.8.0        | NOK | https://autobuild.buildroot.org/results/237c9251a263525928532ffb161ea12c09a6484e |     
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/9dfb67013cb4b453a05d36a98181af835a7ecb7c |     
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/1b95de3ae1ff7ea4347c2220ecdea073f76ed635 |     
  mips64el   |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/19a7029521e5cd0b3b7801152189b5ef5dfe7527 | ORPH
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/45041c17b1a209ff32c7f8fc47a8ccdae7a4028b |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/e92938e4f3c29ae29574cf290807ab51f9c8a0a1 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/16499ca72d18826ebc9873f127e09576447abdce |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3a927e349e9219131df05c4e55c786cda60888ed |     
    arm      |    host-nodejs-src-22.23.5     | NOK | https://autobuild.buildroot.org/results/43ed86a04ddcc24fe8ba28995fa6ca1d38d42094 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/74c48ebfda56461ed7cf7fc77a14987891cc258f |     
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/fe92c613ca0653c3c9dd532bb246d45cfa4abe45 | ORPH
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/5b3e7f551520d68ce9a9a35c066f506d8af6f183 | ORPH
    arm      | httping-a1c5fdcf289cf7d1d82... | NOK | https://autobuild.buildroot.org/results/c3962dee0a1bdf5bee6b5623ba14494db08d3212 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/94e55369a879ea619d1a49d3aa4557cc1cb340bc |     
powerpc64le  |       igt-gpu-tools-2.6        | NOK | https://autobuild.buildroot.org/results/7d9272728dfe8c38e42f7f6310ae967ca7e6f866 |     
  mips64el   |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/b820ef3067b9c74c62ec50e4c72a52c23c52a44d | ORPH
   x86_64    |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/a2765ea9e0d00cfff7c0cc19d7a5e0e71fde39c4 | ORPH
   x86_64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/a2c4c902143c5c51ca2c541d5b86bdf2e53d341f | ORPH
  mips64el   |          libks-2.0.11          | NOK | https://autobuild.buildroot.org/results/50cf4df5e2022b58c165d60aae66bc3d88682ca7 | ORPH
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/8d3d8b59c74c729784a612ea0c36b23e83eb47e7 |     
    m68k     |         libv4l-1.32.0          | NOK | https://autobuild.buildroot.org/results/57939e78138f0e8968ff435e50daf9e05a3d78d8 |     
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/74af1af9b95493a5b36f1efae746c37a793289e8 |     
   x86_64    |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/97b271bcc4c86fc1a4b88285d15804e850e5fa7f |     
    i686     |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/73fe71918bd2d17cefe2529bf8112fb74343233e |     
    arm      |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/19e8b84002907a988c5c9b19c9ba6e750c5f0e1d | ORPH
powerpc64le  |          linux-7.3.8           | NOK | https://autobuild.buildroot.org/results/66a77b6f8766b8fab7309f4f064083ab1b8c54bf | ORPH
  aarch64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/c52a0f2d9cdc3b0e7e6675b96a7b4dc94c166bd0 | ORPH
   x86_64    |     ltp-testsuite-20260529     | NOK | https://autobuild.buildroot.org/results/0b5567e49c3acf37a28d7254ab51f492a8b40e33 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/4d48f69a052486e1b4fcd8df7c073c0d49b159f9 |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/0f7b62bda91e6fe45abe1347545dd2f3cb601fc8 |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/43f5db2da8d1dbcb3bbf7c08c30834f0f5af56f8 |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/40607077f35e03966e9f3fd164bbfea2e7516c47 |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/e26094ab8a666bda36647057716da6928a5081e8 |     
  mips64el   |             pcre2              | TIM | https://autobuild.buildroot.org/results/92eb28c6da977d1936017732a3b84a09f3c44cf3 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/d1ab6ef5580611cbb770dc25f2e736281666af67 |     
powerpc64le  |      pkcs11-helper-1.31.0      | NOK | https://autobuild.buildroot.org/results/dfeda4d24e63696f894a6a9234c42f84ac282f4c | ORPH
powerpc64le  |       python-iwlib-1.7.0       | NOK | https://autobuild.buildroot.org/results/2d9e6a48fd14e23e1147875b3854c426995f0ac6 |     
   x86_64    |    python-netifaces-0.11.0     | NOK | https://autobuild.buildroot.org/results/7e2c2fd5c59510553b3c71b64bede2ce3346bb81 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/33e91f257f7db2d2e0b5653f5383e42b56fece02 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/a0c7115bd6175ce6d73889d4a42365613fa6d5ce |     
    i686     |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/d3dfd27201a8cd04ba92ba54dfecbe8da52f5810 |     
    i686     |         s6-rc-0.5.5.0          | NOK | https://autobuild.buildroot.org/results/b86beea26485610fac63070309b530496e82ebef |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/19435d0b33eae4859ef64398e0ecadf973db2ec9 | ORPH
powerpc64le  |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/31b500c9bae5c38ea73f2030417d4ce3fe02019d |     
    i686     |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/d60629b394f00daa854ac576391db2e9a9094b45 |     
powerpc64le  |          tllist-1.1.0          | NOK | https://autobuild.buildroot.org/results/fea267b813330ecb5cb46a59f3598b9dd1e58282 | ORPH
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/3b7b8fe621bec294599e0541ba405dcdd0233fd4 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/0002b89bfa1cc4f35147e8b27d3eebeef12ab125 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/459056da1b98d206163f0d490235578a346685de |     
 microblaze  |            unknown             | NOK | https://autobuild.buildroot.org/results/60b8b55007df10ac3834c8c46bb72dfe02a29ede |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/002b227643f21b4cb392190d3a33ced6ffe52d59 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7a426255c8557cc892a2d3b9f6ccba5189bdbf34 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/589f7a595ae9f8c0daa3d16851648d0ef41a1bd7 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/1c88d0f9338cf060fc76ac60cfe39179b89a81e8 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/3bde2b3cb6e599bd769dfc93061a345972872c40 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/df2d6ef87c8ecee98ba1d9189e7c796dcb1483c3 |     
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/5bd31b96529629cc44b04f09f5082779777ee297 |     
   x86_64    |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/453fb56fb3e47a5f165c637d8770d45fe9997b54 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/1dd654822f1d68ec5b4b550ca875806decaf1021 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                 glibmm-2.76.0 | 3 
                       unknown | 2 
cpuinfo-8a1772a0c5c447df2d1... | 1 
                  guile-3.0.11 | 1 
              host-rust-1.99.1 | 1 
                 lcdproc-0.5.9 | 1 
                    nodejs-src | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
rtl8188eu-3baea5afbb67da607... | 1 
                 rtl_433-25.12 | 1 
x264-0480cb05fa188d37ae87e8... | 1 
                  xvisor-0.3.2 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/e006ad72fa1dd9cbd2af521731936d8b83aed359 |     
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/f68d34eec47f297bd753c5e35f8085ee15ab78ae |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/5cc603766f3c92c96a20bc3ac234301ad8f52f62 |     
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/49395c34efae88b2dac36e2869e7e1dd25b5486e |     
  aarch64    |          guile-3.0.11          | NOK | https://autobuild.buildroot.org/results/f2aee65cace3bd9290f328a470f531d44228ebee |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/1137d90fbd1537deada75c6907ec020e7a46b7ae |     
    i686     |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/338878e3da6294eb770bba7f42dc7af0ac48a5ec | ORPH
    i686     |           nodejs-src           | TIM | https://autobuild.buildroot.org/results/cccebfd3776a852365d88a5b1e114ddc07d22e58 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/8ad430e96270be1b73194453c901b35db45f0f1b |     
powerpc64le  | rtl8188eu-3baea5afbb67da607... | NOK | https://autobuild.buildroot.org/results/f4cb0ee15d9b89484d65c637d72d2e9087e997ae |     
    i686     |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/7546905c6d3c5bb311f6344546dbfe75048841fc |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/8e2ab236f9d8e4221839ddc83b66590789ad033e |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/1a0903751f714c8de444f910acb6be21bba990b9 |     
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/4915d1496b897665d80b813361da92d5afb85ac2 |     
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/3f2743fa2d8b35a12223b7938b449fe02681cd5f |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

libfutils-c326ce0cc2a735438... | 2 
                  expat-2.11.0 | 1 
                      gdb-16.3 | 1 
              host-rust-1.97.1 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
python-remi-2022.7.27-37-g1... | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |          expat-2.11.0          | NOK | https://autobuild.buildroot.org/results/a73cafb15203d02301d7c7c578832ab05713272a |     
    arm      |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/64f4c15bbe125b57b992c55286bd152224bcc5cc | ORPH
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/05b5450d7b07fc62c0b764b7a66b339adf4386c6 |     
    arm      | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/c710b9164095f74599b1b6b59fbb0a6630261f37 | ORPH
  mips64el   | libfutils-c326ce0cc2a735438... | NOK | https://autobuild.buildroot.org/results/1bffba4e71426610d26f8f9b49ea585e2358cea5 |     
powerpc64le  | libfutils-c326ce0cc2a735438... | NOK | https://autobuild.buildroot.org/results/467e49dbda1173b82992206c1d622f2dd5f34b59 |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/3132bdcb1c448511b8a5924bfc075cc9cde4a786 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d37b562fe1045bf3710c2898d9db005862186a76 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

            gdk-pixbuf-2.42.12 | 2 
                   perl-5.40.5 | 2 
                    ccid-1.5.2 | 1 
          chocolate-doom-3.0.1 | 1 
                   fwupd-2.0.4 | 1 
                  iozone-3.508 | 1 
               libnpupnp-4.2.2 | 1 
                  mender-3.5.3 | 1 
   openvmtools-11.3.5-18557794 | 1 
package/linux-headers/linux... | 1 
           python-zlmdb-23.1.1 | 1 
                  scrypt-1.3.2 | 1 
                    sslh-2.0.1 | 1 
                       unknown | 1 
               valgrind-3.24.0 | 1 
x264-baee400fa9ced6f5481a72... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/68a99ed32283544934f8e46a5ef483e4d74444eb | ORPH
  mips64el   |      chocolate-doom-3.0.1      | NOK | https://autobuild.buildroot.org/results/67adedbc462d8a9169a51b85366e5320c8fb6aa3 |     
  aarch64    |          fwupd-2.0.4           | NOK | https://autobuild.buildroot.org/results/753bc1eca5eeac13d7a5dc63d5fc66170b50e0ed |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/d70380ad291ffb22364bdb2364cc5523175dde00 | ORPH
    arm      |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/405ca6fb93b25783e6c8efae701719675722553c | ORPH
    i686     |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/9a7dde631880177dd91c7992eb10acee1bd1ed1a |     
powerpc64le  |        libnpupnp-4.2.2         | NOK | https://autobuild.buildroot.org/results/6225b92f57b0fff4246e4203198f0ae55a168337 |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/725d3fea77e26ea78deb45f24dafe9858f51997a |     
   x86_64    |  openvmtools-11.3.5-18557794   | NOK | https://autobuild.buildroot.org/results/1077dcf920f8aee8333b3c206bcaf235bb1d1325 |     
  aarch64    | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/80a4c1b97d7f180b4a5aae7c54f7b89d523046fe |     
    arm      |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/93187cf24ce8a592116d803c8f1ec4532bbc10b0 |     
   x86_64    |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/b9e7401ba0b983a10541b110b8b69f2de2064ad7 |     
  aarch64    |      python-zlmdb-23.1.1       | NOK | https://autobuild.buildroot.org/results/681f998479ab03fde05d9e5fb9bce77ec0d65609 |     
   arceb     |          scrypt-1.3.2          | NOK | https://autobuild.buildroot.org/results/08df675af0244ac58fd321bf64abcfc0f6862549 |     
  mips64el   |           sslh-2.0.1           | NOK | https://autobuild.buildroot.org/results/9e0f16a643ad432b772c8b665699ba3bfb4cb1f0 | ORPH
  riscv64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c3dd4d4bc5cb605a9cac466af7855d5479c71554 |     
  mips64el   |        valgrind-3.24.0         | NOK | https://autobuild.buildroot.org/results/8add7d97b2748a5121101a49e20e90ae4cc392af | ORPH
    i686     | x264-baee400fa9ced6f5481a72... | NOK | https://autobuild.buildroot.org/results/07fd7935908413725873492a26f4580ea9ec6cb7 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
