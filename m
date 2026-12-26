Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA758606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 04:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bMvNSutF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q80bzAqC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9514406CE;
	Sat, 26 Dec 2026 04:29:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pAfiZLsZXcRj; Sat, 26 Dec 2026 04:29:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1072E4056A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798259364;
	b=Ityj/22W66SOnEyuYy1t/9NAu1DOZpHall+rdCOq128y7qqEzpHXyItpf6hNfgVpHL1I
	 W9pBpG5uoWyEpBFvQdq0eNpOPwcg0JEyiHij/F7ajb/O8ekpkX2UBomjV7JR5RzGD0WBx
	 NmHd+BZUKVkcupqQ7ND9u/mX+5X4OS4srOn1NCuxFytpNtaGrnpgbrIDUdUdE49qsj1r1
	 5gkW/1AKNOEy6+ONap7N2GPCfR8dOOvPQ4UqEmopDH6Ffqbp6zX2bVPpTqN1rXZPUDDhS
	 /Y9xYidL4gxf+CB4z5F20iDF4iaRUH7XYngE+oTUtFYiWCjJyHfZyJtMJXl/LuJCiLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798259364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KC3vdPqd6w9GIZRiIsadlhpdn5Q2jYM5z0T7H7XGhjc=;
	b=BEiw0O6IByHmIL+gb8/+imisBFxVIizPjDbOvU1zOM3F0ZcLZ3tdWIe4FRARdeqhdVOq
	 2BFywthtvT8Jw88BbxyfxP2LggAR3s9G2tBD46Cxsrswg/r03brBBOPpYDBPBa7QWJ/Lw
	 a31ka/gDIGbRlIISgIN/LeeDuzZ6IKus+y6swp7Xi61QSTw26dYccdSQkxxm9i3WVsyd5
	 EsDt/J4wuaQjANhwhIMoNbI6Gs1cZbDTX1+igiNAMNH5MzlSahSwjpEch4z75m7nkvc5y
	 JxzBPed81+3UtBS+sLempcida+G1sfjUmH7S8UKI1viAwKO3DQfazFqsZPbHet1tVhg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798259364;
	bh=KC3vdPqd6w9GIZRiIsadlhpdn5Q2jYM5z0T7H7XGhjc=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bMvNSutF4/5AmqPjhwGOtFykwVOsQGZHpEhm5yqSfoMlotwILFPYZCmvPsfejMdKK
	 I+pq9s05/8h8ThkGD4nhhREgZRUDZaCTjGPEoo87fyGfQ+iVPk3OW4lJ1NQNTuxgk2
	 wVnU+u16/KHE8vrGORFWnTGMy4zBAW6bR9Sg1bSY41vXAEqiXwdHT3SDT8pvueLGim
	 e7LsIJQIyQ6KH+ZTQYOUuiXuELFiZFdO/GrcjKDWih5P9ag5NAtS45nc+R9js7AMQ7
	 wuyKNfRNcBJXdCNQpILgmTXaUBiWymH0bC9EoOTrG6DCrT/Q46tQ6GOglD16oJfMED
	 mcyDp7jG30QJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1072E4056A;
	Sat, 26 Dec 2026 04:29:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 336C643
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 04:29:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0FC856061B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 04:29:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h89V1euSDuSp for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 04:29:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3FB0F60619
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q80bzAqC
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3FB0F60619
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 04:29:18 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so32620985e9.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798259357; x=1798864157; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q5xbaSEx5ByfqQHw4ik0BGLEYOWBm6zoXQy980GlOF0=;
 b=Q80bzAqCE4mfr6KD9jU52vMUeSE0ezzbMNupkjiRS2Rpf3kFyF23IE2UjTQXWZWQrC
 9OjdUrEXWlptjUcRGpFz+DcyEEnY2K5ymAeseUNLHg/XmaNaWyYBc2DLnxb1ooEEc0Mq
 gxy7tEXi1by7Z9wkuLjsrQE9OpOz+JKQsJnGFYmuZCs9ub4vlFsB5o47sCKInJqX7xRc
 FhHAQX6R0MioP7sKSswJ7DQvPUZ1OMmwfmS9IuJWaOTeLPTICeMNa7ohY7dXB4yFjICc
 b4xVx+u6deH6LKoBKg6rkDNCP0F5yhwk8c41sF1VMN0MVxPHcek/LwGU/2UkaTh0zvye
 1OiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798259357; x=1798864157;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q5xbaSEx5ByfqQHw4ik0BGLEYOWBm6zoXQy980GlOF0=;
 b=xhgzat+hozyiyE261n+UGXp8jBbwwk088j+H0MbX4mLhI6a6k7COdfKKbdsz+N+eYS
 MRJIJ2hJlK16flGcFiZEJknUTqNa5aNaSZAMis6sjnnCfN6H0r03n4t4H27tFd5bvNLr
 dKrqsupi4vkXPLs2NTDLnnj4JJDFLynAxt2rCi+C83qKG5a3ooXpmi1EsHtBeqlX7xQY
 vbj5ylEY/0OFAOhclo7+Ry+cpRAcmaREMTC+S9Kd2ucYvQcFTD26SeH/YlT62gEHK644
 ZGP47tzAkzIbCC1QQpla1znSiZMJwhl+6n7o7Ah432r54aogtdojyQkuo0B+kzRUyCYR
 rBiA==
X-Gm-Message-State: AB4q+uF6kLXNC214avw2IRTwrFijUQCMExjyqwwVzNMMP/Jfs37ZG5it
 hixfSbnSYsAMOgsXcVVydNfmtCV69gAzgM2kTv4eK9mXi4z7h6tHmS/hS0olZdhg
X-Gm-Gg: AZFdTZdrpOJbfuUsCBkygjhXgaGUl47j9jnQS7dxaJcqM86Skj3hjMqkKlsxMofw21s
 GSDvhxU+iAQTQjwCqm3uA261cRTmbRAXeBaXgVpFadnfw3eyE4o2WUbamEsdj3fTeqjR2Es5em4
 HPPaNQEwqFFHickA4g2wC8u25CrxMyhpoaPeSabILFPBaW28vUPPPtav+q8iAPZQ0WdGNehXLHS
 jhj/9ftFRKq2k9ycXdt3pf4bTH4OZlg/4FmvAgnB6RS9bNSmuuYhY+i2wQ72Gi5DyryzyQ2kK1J
 IgkbZeHjyIAQRKkKlcDdbYyzpqgrbwHM2gpAbOLTNUr4wj7aXN//srzmp2QBxnpjK63V32Qiwyv
 8wYe46MklfREIcL9/4iYmUrcNHDH81UnoAhLwtygSDpzzIwI/TCMwZoD39wFnUJmN8DL01pW1bQ
 9Zizlau7I3xDlVPdtHWyyhrE2WhxJukO1JCDWGm4xcGjied/0Ly+vgIRkE02vmVWgZsLjJ/RaU0
 20/qfvXrbGq/qVKLFIQxMRoNd+TIMGkHtQg5qAv2nmNuSCuQGYxUYqJjV8rlIt7BW8+5s1EOpD2
 3J0eMvqiEJc/hRKs2fUl+MV0rwOz0mPwRKmdF3TIRapOGuOnbFSaDAi7NG0HtTav2anIA2yZK0A
 =
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr213090405e9.12.1798259356905; 
 Fri, 25 Dec 2026 20:29:16 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm553695035e9.0.2026.12.25.20.29.16
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 20:29:16 -0800 (PST)
Message-ID: <6b2f429c.b1c1121a.1e1b0c.4fec@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sat, 26 Dec 2026 04:29:16 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-25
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
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-25
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  9  | 15  |  0  | 24  |
  2026.08.x  |  4  |  8  |  0  | 12  |
  2026.11.x  |  3  |  7  |  0  | 10  |
    master   | 73  | 226 |  1  | 300 |

Classification of failures by reason for master
-----------------------------------------------

            host-crudini-0.9.6 | 24
                       unknown | 19
                host-odb-2.4.0 | 11
    host-mender-artifact-4.4.2 | 8 
                 crudini-0.9.6 | 6 
               libglib2-2.90.2 | 6 
                      mksh-59c | 6 
                  ndisc6-1.0.7 | 6 
        python-automat-25.4.16 | 6 
               linux-pam-1.7.4 | 5 
        python-executing-2.3.0 | 5 
                    lua-ev-1.5 | 4 
                    mraa-2.2.0 | 4 
                        chawan | 3 
                   linux-tools | 3 
             parsec-tool-0.7.0 | 3 
                  xxhash-0.8.4 | 3 
             batman-adv-2025.4 | 2 
                bpftool-v7.5.0 | 2 
              fastfetch-2.73.1 | 2 
             fswebcam-20200725 | 2 
host-google-breakpad-f49c2f... | 2 
             host-libbpf-1.6.2 | 2 
             host-rust-1.100.1 | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
kismet-52bcb902e36b2df1562c... | 2 
               libnpupnp-6.3.0 | 2 
               liboping-1.10.0 | 2 
               libunwind-1.8.3 | 2 
           libzenoh-pico-1.2.1 | 2 
                linux-5.15.227 | 2 
               madplay-0.15.2b | 2 
             open62541-v1.5.10 | 2 
                 openmpi-4.1.8 | 2 
                  pdmenu-1.3.6 | 2 
uclibc-ng-test-132c6134d691... | 2 
ulog-0389d243352255f6182326... | 2 
           virglrenderer-1.3.0 | 2 
             alsa-lib-1.2.16.1 | 1 
azmq-v1.0.3-54-g819b24035cf... | 1 
                  chawan-0.5.2 | 1 
               collectd-5.12.0 | 1 
            dt-utils-2023.11.0 | 1 
                   duma-2.5.21 | 1 
                 e2tools-0.1.2 | 1 
edid-decode-6f117a8f8c0e76e... | 1 
        edk2-edk2-stable202608 | 1 
              fftw-quad-3.3.10 | 1 
fs/jffs2/jffs2.mk:71: /home... | 1 
fs/oci/oci.mk:105: /home/au... | 1 
gcnano-binaries-7c181cacf89... | 1 
            gdk-pixbuf-2.42.12 | 1 
                           gmp | 1 
                 host-gdb-15.2 | 1 
            host-mfgtools-0.02 | 1 
          host-mosquitto-2.1.4 | 1 
              host-slirp-4.9.1 | 1 
           janus-gateway-1.4.1 | 1 
                 lcdproc-0.5.9 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
libftdi1-v1.6rc1-2-g92d657b... | 1 
              libgcrypt-1.12.5 | 1 
               libinput-1.31.3 | 1 
             libxmlsec1-1.3.13 | 1 
          linux-6.12.114-cip34 | 1 
                  linuxptp-4.4 | 1 
                    lpty-1.2.2 | 1 
        ltp-testsuite-20260930 | 1 
            lua-flu-20181218-1 | 1 
                 mbedtls-3.6.7 | 1 
               mosquitto-2.1.4 | 1 
                    musl-1.2.6 | 1 
         nvidia-driver-390.151 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
                opendoas-6.8.2 | 1 
                   openrc-0.56 | 1 
              perftest-26.01.5 | 1 
                   perl-5.44.0 | 1 
python-farama-notifications... | 1 
         python-logbook-1.10.1 | 1 
        python-mimeparse-2.0.0 | 1 
        python-pure-eval-0.2.4 | 1 
          python-pycares-5.2.1 | 1 
python-remi-2022.7.27-37-g1... | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
                rdma-core-62.0 | 1 
            resiprocate-1.14.0 | 1 
                rocksdb-11.0.4 | 1 
rtl8821au-3eee07cb78dd0bc9a... | 1 
                 rtl_433-25.12 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
                 rtptools-1.22 | 1 
                safeclib-3.9.1 | 1 
             sema-linux-v4.4.5 | 1 
                 systemd-262.2 | 1 
                tpm2-tss-4.2.3 | 1 
           uboot-tools-2026.07 | 1 
               valgrind-3.27.1 | 1 
                    which-2.23 | 1 
wilc-driver-100206bb76ad8e4... | 1 
yavta-583bedefc2a247d2cfd32... | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/321d07cb46b1bc0bfc21f2d0b5abf22f3307a083 |     
powerpc64le  | azmq-v1.0.3-54-g819b24035cf... | NOK | https://autobuild.buildroot.org/results/e676a163c766ed3da84bbcdd068e41b5c371bab5 |     
  aarch64    |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/d380e73db0a17d2430ad6f3381dbb8c73f43311d |     
    mips     |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/0ef55e06bd8a1fb5a096e4e02e309116f3f5c664 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/284290e03752c9563e6895d6220169742862b5da |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/4e5298e021f9f3382fc98e130ee6eb9e074e9301 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/c9a13d739a6b2a8336d1eb59e6d88d21519df9d9 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/c936eb50ccec879d174108cfd137e149fa11e3c2 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/9f3445a49ff6a8f0403b53f3c633ba363cb9d8e6 |     
  aarch64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/3181318b8c4e1cdb4741571c9ce0a8bd2f90f071 |     
powerpc64le  |        collectd-5.12.0         | NOK | https://autobuild.buildroot.org/results/d0811e2c8765b76579ac86287021c414f6e506be | ORPH
    i686     |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/f03b7f77681e7893cfa900e9fa4910996a8d420d |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/f037cce351c850d7cd437436ba9e8e7002585976 |     
 aarch64_be  |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/4d0888bd99eb2838cf4581e60720155069aaa15b |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/19c212836f6bf035158759fc1b2ad26d417e6e51 |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/154043164e9efe8fa424b82b49f65bcc06a58a73 |     
  aarch64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/44d218a4106be9764b4533f0118b52b29923879f |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/90f3feac2ae597143eb2a17ee9696aeea0724551 |     
  aarch64    |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/fb42b064ee388b405fe06d858a43f2594c271259 | ORPH
    arm      |         e2tools-0.1.2          | NOK | https://autobuild.buildroot.org/results/03bf39110dda998b3c7c6f9c042aa34d0341ff38 | ORPH
powerpc64le  | edid-decode-6f117a8f8c0e76e... | NOK | https://autobuild.buildroot.org/results/8d4a87a2a765ef1a0c186ec3323d6ecf6e73e6d0 | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/72e0d479af85b519464559ea0aeedf487575e01b |     
  aarch64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/908d9d07179721817c0f536d40babb2c215f13fb |     
powerpc64le  |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/2b7ed64430f252dcb65c722c2b3f5cd0a61177e5 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/338a6f87ca741ccaf2bd668d4ca56cdb6e3c49d8 | ORPH
  mips64el   | fs/jffs2/jffs2.mk:71: /home... | NOK | https://autobuild.buildroot.org/results/64893b32bda0e9449311a1cd108e470cb9265021 |     
  riscv64    | fs/oci/oci.mk:105: /home/au... | NOK | https://autobuild.buildroot.org/results/e9f50524100e2352aeb9fcc8402e6953f45e0fc1 |     
  riscv64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/ddc01cc70fb580d1a48a3d1652cfee1962436259 |     
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/28cff4fc8afb6d1bd580714742093bf1c1427bb3 |     
    arm      | gcnano-binaries-7c181cacf89... | NOK | https://autobuild.buildroot.org/results/1e55c05184c29d915333deeb82aeeff48f4eaa7f |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/bb2202a5b49bfca6dd407eb9310460ef5e39cdf7 | ORPH
  mips64el   |              gmp               | TIM | https://autobuild.buildroot.org/results/35d992a8f3f3043fe28b47a8c3ca120674ac52b9 |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/fa04ccd9b8f9de40eef8bfcf223501fd25dda295 |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/67ec1d30ce69bde1ae87bacfbefcb19fff681681 |     
  riscv64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/40e34a0c46edfce82487bba7461a55f22f347cea |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/1a365dfca59ccc46d4c2e17c3793809a8c06766d |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/3ba8ea83c5cbdd786d1bc229580be5d858f71c7e |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/847b8aefcca654dc911f28e7175cc1d8b9fcac7c |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/54a54405837980a48174f6370425ff8e3479ed4a |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/9e23e28dab88fdfa187ce15f789efd4e094ff35f |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/15280f4a30ef2be744ad64b1389833aec0e23497 |     
   mipsel    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/70659bd4e9ca2cb787819d58df32c2ec4060acc0 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/6f569279b85f05e5159997eaa9922b46707b940a |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/8eda8c642571c34fbb88f7c7f5ee35372c4d3cc3 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/1eca4ad0cb1420e7d54679408a909428b4318493 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/e62c57ed9327ca2327739a7c4d6338bed2154f65 |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/789cd0d39545e29706db83203ccb9b80b8da4d35 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b9310375d7442b9554691c3c10c5ecc0582f7845 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b1f704269b4df299d5e850bf96414a120627686c |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/25e7c839b496f326c89c6afb563740b84c173d25 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/3e8c83b0532b915bd33736a5c37f84f59a522a8f |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/c011a6e06a076c156d5545c580c1f639ff8fbd77 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/38b3ecc9638fe7544213baf82a3502f5fdd88822 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/875b512359abc044f0720bd663200878201e1c94 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/2ecb51b4e43db7dadce906e004060ac3975322dd |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/e24b7c70f6906291b7467000496c4063fceb1b5a |     
    mips     |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/a4df33971452e191fd1396a6977372e40ea058ae | ORPH
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/eaf9e47b0ddfe32468348933a6c5154b28428bdf |     
  aarch64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/edede9cbece550ecb470ab76801917c920c55fe6 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/2ebf67fda5885a18c1130f577cfb4af4ab11a35a |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/cd00d46b6fdd4c91b09551d67c7414a4fe181ff6 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/612fba3973344e6a66b2065a08c2a9d058c4fc25 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/eef5f83c6ee272c3f89389e898e19209d259244d |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3f8b54160bbf705b70f5da03dbd3530bed372268 |     
   x86_64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/16e4525442c14286a934ce9d7d90d64958c7ae8f |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/1a8e15975c31091c2ed08832d6dfddff9943c75b |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/2041fc4d1999d537c205abc5cd31539d59896fd2 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/f40a2ffe31718707559a55ad3a59918b224a75d4 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/f021a93f93758b867ada3dd4d0c858255f48c2e6 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/917c3f7f31e7ccdde3f6124aa8650d22849f3dc3 |     
   x86_64    |      host-mosquitto-2.1.4      | NOK | https://autobuild.buildroot.org/results/a325844ca33f705ef84bdfcbb804dcd8390dbae3 |     
    i686     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/1720cf461f79c8ef3f59a706ab29a2caf115da48 | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/fd09148b4c74d21459d44e7f4cc07cdfd5679c54 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/5c413d19cff21f48b3474cc4ba24f059f23fc536 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/1c4c202fd62b32368a63161a0d366479be174e05 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/6ebf666919758d43a8e8815bc1ad4c21cf1aed17 | ORPH
   s390x     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/a5675a4ecd3cc0b2c51b5de33ce300381bdc2d6f | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/6af17415d5e8c2d1deb30250d96ad118fd827445 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/1bdff54bf429ffc338677ae49368a70b04e566a2 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/599095be85441525500bb314fe7275a28a8d1858 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/036ae3cecc3bdfbaf927fe7b5dda54888f70e223 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/6b0e3b2818979ab55ac915108fa73baf0b926074 | ORPH
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/79fefa0ebd2cdc59e4ac8076188b04883af72ce4 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/f688de7c7ebf820cc13e55af47cedde7c7bc2b2a |     
powerpc64le  |        host-slirp-4.9.1        | NOK | https://autobuild.buildroot.org/results/0135b3c1d1fbf56f811d8b910cdc17e020d30df1 | ORPH
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/b0f9aa9e012ec5f6b67f46714712c5a49d15c425 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/8f9379fa886c51b60b5500cc7678a02eb124c6b0 |     
  mips64el   |      janus-gateway-1.4.1       | NOK | https://autobuild.buildroot.org/results/d0aa40a30ec4d50dba96cc412448102b568583bc |     
    i686     | kismet-52bcb902e36b2df1562c... | NOK | https://autobuild.buildroot.org/results/07f5ba959c993ffb9b6901772f27755ffce6aeff | ORPH
    i686     | kismet-52bcb902e36b2df1562c... | NOK | https://autobuild.buildroot.org/results/b1efc3e05306965c759a9fd8d8552ad1d580c84a | ORPH
   x86_64    |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/94fc76d68d6cd95d18d42bbfd32b265831aaf2e9 | ORPH
    i686     | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/a565d2632cc4f7e8f7cd722f2ad5f53417cad207 | ORPH
    i686     | libftdi1-v1.6rc1-2-g92d657b... | NOK | https://autobuild.buildroot.org/results/5a2530e5b45931c646af9253d10445134722bcaa |     
    arm      |        libgcrypt-1.12.5        | NOK | https://autobuild.buildroot.org/results/d962e216e981063ae162b545ddb37d75b4f166bc | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/9a3c81b7e484905cd8a5705289f889a7f0a85a28 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/94fdbd5c92dbb7f56e58ffa7df015bd54bbecc85 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/4f1ec976b58bfe1fe74d12fab9940320ea1611cb |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/08f6120f1d07b8bffd7ee4683fcfade79f29bbc5 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/69ec0001820a3e94c6ab263229f9ab82708e230f |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/98cbee3e298033745e4c4040e69ef6769910a394 |     
  aarch64    |        libinput-1.31.3         | NOK | https://autobuild.buildroot.org/results/ab162c755d9c1fdc2ff206efec0809ff0aba9fed | ORPH
  aarch64    |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/fd7704d17f891df1d17a4f0423f2f70618e54eb9 |     
powerpc64le  |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/f25868e9676eb0a750ced998ce6bf90be5e193df |     
  aarch64    |        liboping-1.10.0         | NOK | https://autobuild.buildroot.org/results/ced51a09a91de178fe345323812ac57a924f689f |     
    arm      |        liboping-1.10.0         | NOK | https://autobuild.buildroot.org/results/ccdbd051873295c4fbcc2cfc67c530be5ccfa8d0 |     
    arm      |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/4edca58986bd27d8b135c5120f21eb775d24214c | ORPH
    arm      |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/f98de9639391b94dbff044b04b171b14e85ca71e | ORPH
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/875ca0d5723abb04e107f70f23f64a4631bdc84c |     
  mips64el   |      libzenoh-pico-1.2.1       | NOK | https://autobuild.buildroot.org/results/650c2e20a791dc95e43bf65a01b7cd282bfe60ae |     
  aarch64    |      libzenoh-pico-1.2.1       | NOK | https://autobuild.buildroot.org/results/134a2b8ee8ce31c11381656caba3345ed4a70ee7 |     
powerpc64le  |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/77b533e7744cdc3a26a0c011c72a99d8435b3648 | ORPH
powerpc64le  |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/d8a892ace6eb6eadc9ae29f5cfcd7ec8a07ba451 | ORPH
  powerpc    |      linux-6.12.114-cip34      | NOK | https://autobuild.buildroot.org/results/90853df2a21c202061cf6e19ba99e345675a947a | ORPH
 microblaze  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/fbc41e364cfa6170d08a39aafd705fffdadb7230 | ORPH
  riscv64    |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/ae10e2c593ff4c99016979c5fafc60d507b6bf78 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/5a811d21d180ae7b34ccd6e53711a2027b3e1249 | ORPH
   x86_64    |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/fa9fe0686b2d01c0ba8a18974f42d247e5c3f1b1 | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/32321f670c544efb10df3aec75a19a0c57cc281c | ORPH
   mips64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/edc795868bf70860d11460f945372d5e0c73773b | ORPH
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/79c40a66b8069056b22f714d6f68a49e87106bcd | ORPH
  aarch64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/d4300b1abe6726f73b4e22cc97e8cd4887dd7600 | ORPH
   x86_64    |          linuxptp-4.4          | NOK | https://autobuild.buildroot.org/results/6264367e713a24c204a6b0ef431458f9d2848bf4 |     
    i686     |           lpty-1.2.2           | NOK | https://autobuild.buildroot.org/results/d741852b34b2fba3a653fe86a17237a213fdbcf2 |     
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/54e321f6b473d74cd45efa78ecc9d12698c0f376 |     
    i686     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/f6642763c3bfe2312d1f7a1422432fcba5cef4ec |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/d68a5d18b3b80754c22e112ec4521f4164fbadbd |     
  mips64el   |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/91d3423cf74e78c84773b4af6b67e1630db543f7 |     
powerpc64le  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/c562c1f37acde20211a2f9dc54d3149dc5a734a2 |     
   x86_64    |       lua-flu-20181218-1       | NOK | https://autobuild.buildroot.org/results/ad3772bb26cc2a9fea4ef03ba919f713a88ef7c2 |     
    arm      |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/16f1b9aa05295d72be6bc9a58112195a3e5c7f80 | ORPH
    i686     |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/6ef525f44d3df1b4f7e886d833b110a692fcd1e1 | ORPH
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/4e065b46402ad4c8fe4c5f1b2e0e7950ac235766 |     
powerpc64le  |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/d4163bc68fdef4d30f7b4f7ef3c1538f01562c29 |     
    arm      |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/7aa7210ed0687e0932df588e82214fa36314b437 |     
   x86_64    |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/1619106c771051dff3422577e256147872cf2f75 |     
 microblaze  |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/7abf160f92018c592dcdb7411f2ae0193936d613 |     
    arm      |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/73dc2ee3ebf46c17a918db47a6a74af906725be5 |     
    i686     |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/512e06673e23f5919c5a6b4936b96c7f0380dad4 |     
    arm      |        mosquitto-2.1.4         | NOK | https://autobuild.buildroot.org/results/fea5b4ebd76206c144d5c4fdf2376cbbbae93943 |     
  aarch64    |           mraa-2.2.0           | NOK | https://autobuild.buildroot.org/results/8594822c74c00ef63a85fd5a17a2ccf609dc1731 |     
  aarch64    |           mraa-2.2.0           | NOK | https://autobuild.buildroot.org/results/ff6c3ef17d9cc1d6d0d6d1d8670f980beb757be1 |     
  aarch64    |           mraa-2.2.0           | NOK | https://autobuild.buildroot.org/results/ef7067d15aca61323c702e896c25d8fe9b3fc214 |     
  aarch64    |           mraa-2.2.0           | NOK | https://autobuild.buildroot.org/results/44c7bf040208ecad0ddcb16c238adcb5e32d9c20 |     
   x86_64    |           musl-1.2.6           | NOK | https://autobuild.buildroot.org/results/3a324c2cadcc06591e89647dd1ea94d943ca87e3 |     
  mips64el   |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/66cf30418c73d315c722d51c11764b0aac73ec41 | ORPH
    i686     |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/d38a7db6669e56c511078c4070984fdff00c983f | ORPH
    i686     |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/8ff6b740f4c85be3d48bb3b0010c4ff374e9bd28 | ORPH
   x86_64    |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/b1d49bb0794a7edfb48117aba0282b9eba7d4e1b | ORPH
powerpc64le  |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/24fb9259be5164974e6a3db05b11226129299c85 | ORPH
  mips64el   |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/9beaeaf5387f2b70d83866da728664ae54f184e5 | ORPH
   x86_64    |     nvidia-driver-390.151      | NOK | https://autobuild.buildroot.org/results/23569eb37c4f28cdf240bcbd708cca1673b6a56f | ORPH
  aarch64    |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/6f83bab0f2ed284c95aea8c894f4f816524d84f7 |     
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/0a5da3d87f6fe340a563dcba2e2e9026e905c8e0 | ORPH
 aarch64_be  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/97d482e5d0606ae2201eea0c8a2ff75e489bfb91 | ORPH
    i686     |         opendoas-6.8.2         | NOK | https://autobuild.buildroot.org/results/544295cf233cf1837ba51b4a95bc4e04f8c6e3a4 |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/345d877166c5839e3df37962b1d36025afe00931 |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/7bb254093b903c145bb8314dd0d5ff4ef1d86953 |     
   x86_64    |          openrc-0.56           | NOK | https://autobuild.buildroot.org/results/a2fb8745d902112e2e3ab9c22b211fc2cc8d3718 |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/b99cb1b6eaf94ae03bedca8348e4cd7eacf7ea1e |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/3896f453b4af270a9c6f97f074d49cd4b80f4c8d |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/894afafdb5820527718e01538326d47d6b739533 |     
 powerpc64   |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/18b2056a9ca82af61c1b9c0b79f0cabfb9e2d289 |     
  mips64el   |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/9382069c597a5a0f984d6435fe1c8b6c26f1493c |     
    arm      |        perftest-26.01.5        | NOK | https://autobuild.buildroot.org/results/096f1117c6191e4e52d2c53443fe7497d0079e13 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/009b20355d7e50c5a4cbb95eed30a1583b18b786 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/739700a9bc0fb42abfab4aabf4262a64b6a22a54 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/495cbf67f501bea3d6658c2b32d8026237c38292 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/80269862f46fb76692d4f3e045963ea82aa5e31e |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/45b3c0e99d379ba5b8824c4fe374c869c3929f25 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/31e3d79f4e33d67bb3d6302d0bac7aa0f1738272 |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/cc0ac831118d6295bd59d59c3800e036e01dc280 |     
  aarch64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/faea4b99898644ab82d2fbe7c35d7107ca8c9eba |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/912b7b61900641215e11844cd1005daf9f8d6e26 |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/d7405657918abdc0ed8e3976f0897f948e30fe36 |     
  aarch64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/28f298a232fc7752772c85c61e3af1960f4fab11 |     
  aarch64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/260ee4892c3474a87beeb0f21f19754fece5e934 |     
    i686     | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/926fc89baecd456158a3d28560d263d980c51d3a |     
    arm      |     python-logbook-1.10.1      | NOK | https://autobuild.buildroot.org/results/ffcd139fff90ac0ae2dc841cda24ff1bd6b9d9aa |     
    i686     |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/f962f44ba7e1f13c9a7d0195168c97061871e8e1 |     
  mips64el   |     python-pure-eval-0.2.4     | NOK | https://autobuild.buildroot.org/results/8f61d79f323aaa6ae932e29825cfefb91d243bce |     
powerpc64le  |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/908575998c40c1778fd8d10ebf2091073856526e |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/feb99661b9aa2d348b10ab3a33fac6e6e2bfff77 |     
  mips64el   | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/9d74bc189f80ffbb0798051918bd35d79d7a6285 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/7b15413be2384293ea6f200454216930a61535da |     
  aarch64    |       resiprocate-1.14.0       | NOK | https://autobuild.buildroot.org/results/71f693af6eb342520b3fb676026ebddc54accc64 | ORPH
powerpc64le  |         rocksdb-11.0.4         | NOK | https://autobuild.buildroot.org/results/7f1cd32b1bdbf447a556b2c9516d5bb15c7eed34 |     
    arm      | rtl8821au-3eee07cb78dd0bc9a... | NOK | https://autobuild.buildroot.org/results/0910c6f8cd0fda2882b894edf7076459604d5d77 |     
   x86_64    |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/e428b975d0c5edeb0e55e8ef8a85ea79effe3c39 |     
  aarch64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/cb4ba385241fbe198a3a8747879637456eddec7d |     
    i686     |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/184c1fc1696ecd829180330f6282b192f5780f2c | ORPH
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/74b0e074df5597990f16fa8d52638b1bbc1c4387 |     
 aarch64_be  |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/db891ab1a4010b414e6ee689bb70a4dca731ff03 |     
powerpc64le  |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/b74eeac1380ea19b42ed21d926524f4685b67700 |     
  mips64el   |         tpm2-tss-4.2.3         | NOK | https://autobuild.buildroot.org/results/2dd8e314d9da81b8ef690e8b233e08340d807d90 | ORPH
  aarch64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/6537e914b9f782ca4aac0965477bdaddfeb066d4 | ORPH
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/af74fbb4903bf32981b42be92cdea62e702d96bc |     
    arm      | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/c21cf2009747f4afb12e3aa47d155c2d423dac0e |     
  aarch64    | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/87f465c8c84d496f9e2c0e96cb563c84e663cc3a |     
  riscv64    | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/91f0922ffab1f6e3e72ddd4e76958638d88b8178 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/85900194a06370d91a5c85f4d6f368aa249a427e |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/40897741c640488aaf75f2ac65cf8ea6b90eee7e |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/e0bb27264c06fff7bc714265a7ed87c920642ffb |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a9aefa153f7f12d98c882b60078ba85cd8f8277d |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d02efa7802664631526df6a8c0b7eeb869302d17 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/5e9405a891ebbcb3b16febef86d23775bb3ecbac |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/2c287620c2fce9951cf628c8e9460faed6745064 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/6a9da35a961a42ef1d0f0c1643953194d8776cc6 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/55e6e7c129534582707d33610205e46a60c62625 |     
  riscv64    |            unknown             | NOK | https://autobuild.buildroot.org/results/9392c8454025668aa42c7b6214cef3497cfeb3ce |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/edd78d5af96a7a3abd708b94815035b2fea4c7fb |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/1ad7b34e986b76de45b8b50da9ccc0be163dd68d |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/37a9dad3ad9051a0b31d4bc7fc82301601a53f18 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/0a1c4c2652fab231f284a4f064672944c8163a3b |     
   armeb     |            unknown             | NOK | https://autobuild.buildroot.org/results/8a8c6560f844a7c10db3332c67a9499dba2ec2e6 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c6a5a568384340bd03f4b64fe79def1f0f66cfea |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/0a32748dfd1199692539e28f62ba691624f62909 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0540d245a2dee9b2694323999b879fba437d57a2 |     
   s390x     |            unknown             | NOK | https://autobuild.buildroot.org/results/fd500e2a0637e2d49ea4a0bc63081d9a048e7f68 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/6667c023ea1a55682b26b144bf9c8f5bafe1f1d6 | ORPH
    mips     |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/6033e373dacc81ca491764c1b0132aa729b8e2c6 |     
powerpc64le  |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/096eb09575d5d9597b17fddb2ec1e61972ecd5f0 |     
   x86_64    |           which-2.23           | NOK | https://autobuild.buildroot.org/results/ec8add6f6afbb1f89c7a3c52f6845f884b38390a |     
    i686     | wilc-driver-100206bb76ad8e4... | NOK | https://autobuild.buildroot.org/results/5291ff83ef79aa836405af16f817a3a40f123350 |     
    arm      |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/8f33fb6695e5b773af5d160c33cb2cca412dbdce | ORPH
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/77ea088e7209d31da179f324b2e237c61a2428e4 | ORPH
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/00f0be09492775afd3418f8b37a8c681598380ed | ORPH
  mips64el   | yavta-583bedefc2a247d2cfd32... | NOK | https://autobuild.buildroot.org/results/af6339a7e10cda60656ccefe4f7b7ff0aaf0686f |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                    sbctl-0.18 | 2 
                        chawan | 1 
               libglib2-2.90.2 | 1 
               madplay-0.15.2b | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
x264-0480cb05fa188d37ae87e8... | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |             chawan             | NOK | https://autobuild.buildroot.org/results/d102c2bb9d7d798a42111bb0286cba7a33d64660 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/936b7c1d92d26019c2afe90950337b482aef7511 |     
  aarch64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/f01fd7b9d6b490246701a48f11665f31c690243a | ORPH
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/5d153f8374511b3c0ad90b4b4694a7cedc11b743 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/c6965406974bb14a50a47f008e84232c5061575c | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/f8db4c03fde695bbc2d525b3abf741af05759272 | ORPH
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/46ca83ef4c3d22deb276f28a0ffccd14bc510a05 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

             alsa-lib-1.2.16.1 | 1 
               collectd-5.12.0 | 1 
         flutter-engine-3.29.2 | 1 
libfutils-c326ce0cc2a735438... | 1 
               openblas-0.3.34 | 1 
       python-autobahn-25.12.2 | 1 
               tcf-agent-1.8.0 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/6eea29473dab0b311435d61f3d39ff5ac409d157 |     
    i686     |        collectd-5.12.0         | NOK | https://autobuild.buildroot.org/results/fd4857e1cebef37439c58ec5c3cedd50e32bd11f | ORPH
  aarch64    |     flutter-engine-3.29.2      | NOK | https://autobuild.buildroot.org/results/5b1bcd83796b4c1e16db00b1cf60f1e2696679e3 |     
powerpc64le  | libfutils-c326ce0cc2a735438... | NOK | https://autobuild.buildroot.org/results/fae314d9a07377e3ddafcf3aac9f3d698ad474b8 |     
  riscv64    |        openblas-0.3.34         | NOK | https://autobuild.buildroot.org/results/132e4eac4ee7f990f0f194ce328aa10be88849ca |     
powerpc64le  |    python-autobahn-25.12.2     | NOK | https://autobuild.buildroot.org/results/a007a60d9ffb6b7ce45a50cbc5bb7a69dfa41a1c |     
    i686     |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/21790f87067e39cdc1b926f4dd156d9d48ef94c8 |     
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/b343a2106d78ce2c697455dadd469b9c83f520d2 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              dropbear-2026.95 | 2 
             batman-adv-2024.4 | 1 
                cryptopp-8.9.0 | 1 
                  ffmpeg-6.1.5 | 1 
         flutter-engine-3.27.1 | 1 
             fswebcam-20200725 | 1 
    host-mender-artifact-4.0.0 | 1 
        host-python-lxml-5.3.0 | 1 
                  iozone-3.508 | 1 
                 logsurfer-1.8 | 1 
                 openmpi-4.1.5 | 1 
rtl8723ds-52e593e8c889b68ba... | 1 
                  stunnel-5.80 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |       batman-adv-2024.4        | NOK | https://autobuild.buildroot.org/results/75c91347bd1fb7b3be5ae6adb20b751835851c9c |     
 aarch64_be  |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/425567429aa716c39efca27574390466ab28819f |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/8c78e61b751d3ca5074715ca3f9845f668c56a3d |     
  mips64el   |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/719e08145fcde426a7fe817b91180e97b5888ff8 |     
   arceb     |          ffmpeg-6.1.5          | NOK | https://autobuild.buildroot.org/results/751db3a9d3c22f4591da098d83decbb7e7df962b |     
  aarch64    |     flutter-engine-3.27.1      | NOK | https://autobuild.buildroot.org/results/b284d50fd62e8df6c2fc7ff9e493896ff5b8925c |     
    i686     |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/8fa75da0df167eee01837ff1f8ae9d842be514b9 |     
  mips64el   |   host-mender-artifact-4.0.0   | NOK | https://autobuild.buildroot.org/results/49a6f21812abd0fb8eba7df18ac182a7f93c3183 |     
   arceb     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/9bc984b5421f352c06e347a866dde8d3b9b7bf53 |     
  aarch64    |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/851840bc4643e1abc85356c271f09753f51676d5 |     
   sh4aeb    |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/afc47a6ec2a54384160ed11279cd954a8b50cde0 |     
    i686     |         openmpi-4.1.5          | NOK | https://autobuild.buildroot.org/results/39ebf7cbbbbd526b7ba8967da8c21ec4ce378ea1 |     
   arceb     | rtl8723ds-52e593e8c889b68ba... | NOK | https://autobuild.buildroot.org/results/3bc9d95ca0a0e90f729e7e34b79cc52bf9c5262d |     
  mips64el   |          stunnel-5.80          | NOK | https://autobuild.buildroot.org/results/3cf884981ac139c3b7c3638ad0545c091baf4335 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/f4bdf64699731b9e1d8f977d33c4ba3142077767 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
