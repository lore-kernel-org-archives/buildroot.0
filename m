Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EC8606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 04:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nhRWOykN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbdShIo3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DF0260720;
	Thu, 31 Dec 2026 04:35:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StGK6PAqn56m; Thu, 31 Dec 2026 04:35:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4678D60710
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798691743;
	b=LoCssp71sAvpgBkCOjXYn+YZ+htevGlRVytqa82A38j0kL5IM/hYnCNC6xBS3t5FdF3Y
	 cQxjypoEd1078tDd0nC0EJmzBFQuSXE1QTXsufbMkTvDkFG9+3a69C7pCAhRRUee5UC+o
	 lWpJRYaFWMFxsz6hUDvS0pt58FJ5AAsHb5iX1xWRFi3ZdjoMi5HcU2dXZiMVzHuKEuKE4
	 dFSPVa6TWPgKIxqmfFftwENqszypvQ6ZLOL5QpimfnpY4Ze9oI0NUJjChMApN+8YFHzh2
	 Nx3U46PvKelTZuVdyWAqdIVsRhVivzE8w+pesi58oDCl3g6YbqYvHlgDfm78ae7DPrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798691743;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=d8Yiqosd2OR6CCaZjsNu5/D/X0IWT1w7GkhxcJgIsNA=;
	b=MX3fpAHq/BHRM57AUo7jleuMPwvq8wpmJtO6nvgrBeNwFmgACFcYKTv4nVFOuGQIaZi3
	 7GJk8d04wyr1INNkF+3IgOBNWloVI/sMbreqvNuJLOC1eYpg6GtWdeD932YbfToKhqYnf
	 Gi9RQ7uAIOPmEgFVscsVVnpv3U1i3N6CiVDJCMaWsMle6LYCq05hwxKRvH085daQdYXrF
	 41dSBGleniWsO4Zpqrs+HzfWdi/R+hOM5fRIoKCV4y9Gip3+xIc1NTsYE1O3gJ6y9bKxm
	 KUA3R/6iniSp1vSxL8Mmz7sny1bTNGuia+UAqr4WQas19eNzQb+AHdJuUtqjKIgfqjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798691743;
	bh=d8Yiqosd2OR6CCaZjsNu5/D/X0IWT1w7GkhxcJgIsNA=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nhRWOykNliwt3H/gGjdH36mA7H6US+qnGVQObML7XG2ymp4uqR2uZUXEvLvouUula
	 S9nmQbWI/T9XJG2ZBTGZUAFhMDOHUdfDklt7/BGFonEq2lSQke16s9t8n74aWndPVU
	 hnxC/B1EEeoXqwB1z7AaJY0GeF3u4SksR27DHSzYKF0XF7rl6//fNR5QDuW5jkfhKK
	 eolNb8jw5MpUX02nQdK9ihuw9PHp0UB/ACCG81ds7F9pPOpk/jxhNk9CszpIgcRTZ+
	 yGztNh8ckYuG3/cnrhka+R0jhp/hUsBHjjP7kd6nNa9Vr8LpJ1LiLHdR9eoKapMuVy
	 zX8daZh1K2O4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4678D60710;
	Thu, 31 Dec 2026 04:35:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 110503D9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:35:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EA3D3405DD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:35:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mf0gANqtIlbz for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 04:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1642D40576
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IbdShIo3
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1642D40576
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:35:38 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bf48982fa0so1471435e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 20:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798691736; x=1799296536; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=g/0rpDS3EjAIL7KNEPHT+ewe5OScHx99EnFDE9WGSoU=;
 b=IbdShIo35x8ebqh1/RDwNlKo6o1MohogNDkI3KZbAq2IwxBgob8Ohe3sISh00qLNn3
 bTFNgMnrRpx9usH+vBc/b/QNHzdSpx3m/fy7z660fsB/DS9TgQg1Jtco3YzwNzwQHq2G
 OHGFPvA9XdYWzth9nXkxdVc9ypeDq9E4GU5a9w+YDolNJnvIYjjQaNdY5NyG9sPvciXA
 SamRLs3VOGnX/JUnu/xqUaEdSWugZbITTROacz+3ek1be9jHlrSwBR7/My1yPZWpQEbk
 AZPCY44wrYakUvYaAZd615V3s+RZu/RUrb+k7rNwp1Oc/bqzFGyfTc2DiINfmCtgo5G4
 PoEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798691736; x=1799296536;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g/0rpDS3EjAIL7KNEPHT+ewe5OScHx99EnFDE9WGSoU=;
 b=YCyLy8FWFP/UfaUxfmA9otBcHVXRd3hse9DJs8wjjPnuibaICRbZdaHnSAULsEervp
 s4VroPBdcMSSgslo/KaVeByxXmInxJJXzEf1Fy/QKxCnZRWwkgl9La+VC7XBbOiisEEx
 yej86kWbVUowNE8XScs2h5Tiwc+xGiE29RJ71Zg9t39Kx/Yf2Jo8zliNuhk7sXDuIfgD
 5eqvRXkcDwzLR2w3BPh96juUE4bQmJ78DmCfHmeOzFm3Mo8cYAYOP0EeYndmgBh630Xc
 30Og51l+ixzGeCpglD5XQRgm6kcFTJv8F/ok2Q11TjWf/A4BUlD07ibTr1wp1jfhYVlP
 EMxQ==
X-Gm-Message-State: AB4q+uGtPQc2Iv5pgggiE3U5wJ3QfocrWsvoX1DKTIGgYf4QzUIZdlbg
 ltXDQD4/8rw6CWGJed9tyfax1iixoe8GRXyHlH15Hvo8CaZcBQvD5YlLYKi4mlSB
X-Gm-Gg: AZFdTZdjeBSkcSZUHUAT5jbbKCWSEfQWzKf9zOsIXq3lacTFA8UwzS2mRd7Yz4FTCMO
 +XVZ7oVKVqZAuykDYXDxj5Juj2mOXqeROb7YfsdlHH/t4eXkVJSypKW6CUclD823UFCre7YA2aI
 AGexLEenYrs9eWKYVek4b0yKMwmX0Ox19tnSQMiHfDLCCS3kfP4K6lJEDr4j7hTq7eJwbLMmVve
 iTd+jBwz4HKcp2oYo7Hd1LtvjVFZS5JckAlyO0m/VUJuxWBmH4QmlqnXIMbr9Be9afG2abDQkQ2
 27yqs9r9OnCTqygouZB3SkFq7eUVmYWJwABv4gjtvAyyQQreXz96J8RNwQg/IXDIXTNVsq68ntz
 +jCRKHdvzd+4JACS9I43RZQ+2B8L8tfevOjoIppCJFb0jg++OJ1kM18sa93PCEUAzl2g5YbOWHr
 d1ZqaPpcc+SqELItGHoQ9TQ3Ccof150K5gPcJW2Bh6tWgVMWhKaEr0woFvmMfwdeMiNZ2IGxTB2
 89KiRswhovuMmw6//dHQVoz+oTHc5EHgCyIbNmQiSQ2am21GpnclyhwjALXvuTY4uyGevtyGpsS
 PVVs/bYynLVxkwidI5Fnw+K3wE1e5cGiACTU4XRVyRiufxGmQ5t6/ms=
X-Received: by 2002:a05:600c:474a:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bdcf8b0ab4mr493022275e9.23.1798691736141; 
 Wed, 30 Dec 2026 20:35:36 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm63872625f8f.54.2026.12.30.20.35.35
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:35:35 -0800 (PST)
Message-ID: <6b35db97.b72ac2f4.30d92b.4025@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Thu, 31 Dec 2026 04:35:35 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-30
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-30
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  6  | 16  |  0  | 22  |
  2026.08.x  |  1  |  6  |  0  |  7  |
  2026.11.x  |  2  |  2  |  0  |  4  |
    master   | 67  | 229 |  0  | 296 |

Classification of failures by reason for master
-----------------------------------------------

                 libmad-0.16.5 | 24
                       unknown | 22
           at-spi2-core-2.62.1 | 15
        python-automat-25.4.16 | 8 
                  exim-4.100.3 | 7 
                host-odb-2.4.0 | 7 
               libglib2-2.90.2 | 7 
    host-mender-artifact-4.4.2 | 6 
                   perl-5.44.0 | 6 
             dahdi-linux-3.4.0 | 4 
host-google-breakpad-f49c2f... | 4 
             parsec-tool-0.7.0 | 4 
       sp-oops-extract-0.0.7-1 | 4 
                     crun-1.24 | 3 
 ibm-sw-tpm2-rev183-2026-08-26 | 3 
        python-executing-2.3.0 | 3 
                        chawan | 2 
            dt-utils-2023.11.0 | 2 
             host-libbpf-1.6.2 | 2 
             host-rust-1.100.1 | 2 
     kvm-unit-tests-2026-04-17 | 2 
                 lcdproc-0.5.9 | 2 
                   libzlib-1.4 | 2 
              llama-cpp-b10702 | 2 
                 mbedtls-3.6.7 | 2 
          python-grpclib-0.4.9 | 2 
          python-pycares-5.2.1 | 2 
                 systemd-262.2 | 2 
            tpm2-pkcs11-1.10.1 | 2 
           uboot-tools-2026.07 | 2 
                 uclibc-1.0.61 | 2 
uclibc-ng-test-9f3ae35faad8... | 2 
           virglrenderer-1.3.0 | 2 
                 xenomai-3.2.5 | 2 
                  xxhash-0.8.4 | 2 
                     acl-2.4.0 | 1 
               aircrack-ng-1.7 | 1 
             alsa-lib-1.2.16.1 | 1 
am33x-cm3-fb484c5e54f2e31cf... | 1 
               asterisk-24.0.0 | 1 
                  axel-2.17.14 | 1 
             berkeleydb-5.3.28 | 1 
                  botan-3.11.1 | 1 
                bpftool-v7.5.0 | 1 
                  chawan-0.5.4 | 1 
                 dc3dd-7.2.641 | 1 
                 dtbocfg-0.1.1 | 1 
                 e2tools-0.1.2 | 1 
edid-decode-6f117a8f8c0e76e... | 1 
        edk2-edk2-stable202608 | 1 
              erlang-26.2.5.21 | 1 
              fastfetch-2.73.1 | 1 
             fontconfig-2.18.4 | 1 
fs/ext2/ext2.mk:65: /home/a... | 1 
fs/ubifs/ubifs.mk:49: /home... | 1 
            gdk-pixbuf-2.42.12 | 1 
             gtkiostream-1.8.0 | 1 
                 haproxy-3.4.9 | 1 
            host-mfgtools-0.02 | 1 
         host-ti-cgt-pru-2.3.3 | 1 
          host-xfsprogs-6.19.0 | 1 
                  hwloc-2.12.2 | 1 
            kodi-22.0rc2-Piers | 1 
                  libbpf-1.6.2 | 1 
         libcamera-apps-1.14.0 | 1 
                libglvnd-1.7.0 | 1 
            libnetconf2-3.7.10 | 1 
                librsvg-2.50.9 | 1 
                 libsepol-3.10 | 1 
               libunwind-1.8.3 | 1 
                libupnpp-1.0.3 | 1 
           libwebsockets-5.1.0 | 1 
             libxmlsec1-1.3.13 | 1 
          linux-6.12.114-cip34 | 1 
                 linux-6.6.166 | 1 
                      mksh-59c | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
           oath-toolkit-2.6.14 | 1 
             open62541-v1.5.10 | 1 
            openjdk-25.0.5.1+2 | 1 
                openssh-10.6p2 | 1 
        perl-xml-libxml-2.0134 | 1 
               pulseaudio-17.0 | 1 
       python-dicttoxml-1.7.16 | 1 
            python-iwlib-1.7.0 | 1 
        python-mimeparse-2.0.0 | 1 
          python-pathpy-12.5.0 | 1 
      python-pyrsistent-0.20.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
                python3-3.15.3 | 1 
            quickjs-2026-06-04 | 1 
            resiprocate-1.14.0 | 1 
                 rtptools-1.22 | 1 
                    sbctl-0.18 | 1 
              sdl2_mixer-2.6.3 | 1 
                   seatd-0.9.3 | 1 
sunxi-cedarx-b8f52d913f7372... | 1 
               unixodbc-2.3.14 | 1 
               valgrind-3.27.1 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/232a404126d97f9067ee54473205884c2306bdf6 |     
    i686     |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/84e318c6578f1cf1cd49e29c319e64dfef657125 |     
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/c91a01063b587014902bf37b420ab4c18b010836 |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/04b944a3a82cfb8ed99c791b4b8bbd68259d68d6 | ORPH
  aarch64    |        asterisk-24.0.0         | NOK | https://autobuild.buildroot.org/results/f2d5aa5aa65231449848c09f8387c40783bcdd17 |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/5a90b18da0cfeefaf37217b70d91ed96792801cf |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/95ec867e61a8bfadd00b54d47d6af979fd6fc115 |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/c4f590a2ff9dc63cae70a880ea281ba383be0d23 |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/1fa291c189ac010b14ff37c613c532f93e6c66e3 |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/8096061c13ff067c41a81d4375f08118a6de034b |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/55ebe6d14e6a42df5784d43f195d3ab790449f41 |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/0cf0db6e2904eb871cd9389d1bad2b50783336d3 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/70a9f2af65cce2c2de1783570c8f858a3f8c1d46 |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/5985a4bda9e5dbc9081de3b653219e6ee3d08e1c |     
   mips64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/8b8c1aa238fb0ed1baa119f9779574b3c45cb4d2 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/f24337e291d72a7424040158b8c1fe39b74afb82 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/38055f485dc7e95aadf466601ac134a0fc384e6e |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/fccbfe52ee5af1061d8b8bf2c2506402a6496bf0 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/3399943ef33d4f2f80840a5f44e1fc5e039a60c8 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/b456401e0d0da6874fc265b6e11b263c524096e6 |     
    arm      |          axel-2.17.14          | NOK | https://autobuild.buildroot.org/results/1bab7fe8b87cc1354a90afd06087fe4b81015e77 |     
powerpc64le  |       berkeleydb-5.3.28        | NOK | https://autobuild.buildroot.org/results/ecb0a560979df29f1f0d77774d439a756d6b1fc3 | ORPH
   s390x     |          botan-3.11.1          | NOK | https://autobuild.buildroot.org/results/c531f267dae4ef2a487754b509fae2d9be17cc31 | ORPH
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/27082c6a8a02e80829a048acb211ee53137c2939 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/ddc713b35b4699c54b9ebe2d3788f8351a4dddf9 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/e1b69e1ae6b2a3fdbfe9336abcad14162e5c4984 |     
   x86_64    |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/9078b2f58c84db8f0031d35be846883f0a75ebf9 |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/3debd0beff8df4a8473729954b3a1b3852a33b94 |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/b14dc65851112ba2e45b57fa709eef1705f6ba90 |     
  aarch64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/21b1bff1d15b3f9d0c2bff96c05cc056bb7aba82 |     
    arm      |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/acfdcf4c21ebdae9bc41434df692239f0a7b26ca | ORPH
powerpc64le  |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/14894b4aad363a166d480cb68d3aa17aac525208 | ORPH
  aarch64    |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/a759ce703bcb4dfb15d9544d7d677fcf26035299 | ORPH
    arm      |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/a3889332b2f251c394139136e5d17e486d2ba19b | ORPH
    arm      |         dc3dd-7.2.641          | NOK | https://autobuild.buildroot.org/results/df160a821d2cb6b32b007e3d9c2e0f65798425bf | ORPH
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/494baff10272dec4b7cc5be56ba6a9348e00dd83 |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/ba35fe8795724240efc2f684864d04169f319773 |     
   x86_64    |         dtbocfg-0.1.1          | NOK | https://autobuild.buildroot.org/results/9bc6d2e135614545f2f6f487f21a279cd6e19c3d |     
    arm      |         e2tools-0.1.2          | NOK | https://autobuild.buildroot.org/results/f3154f3d4ecf9944b4060fc5ba0965c870067132 | ORPH
    arm      | edid-decode-6f117a8f8c0e76e... | NOK | https://autobuild.buildroot.org/results/9a4c444520536e50b1c6678f77e4592d3877a19e | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/e109b0aa7576f36cc611231b62773e93cac733d9 |     
    i686     |        erlang-26.2.5.21        | NOK | https://autobuild.buildroot.org/results/9eb78f77652c4462cbc755fa85754d3cf98f3250 |     
    i686     |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/6274262448e59759c740e64bd13e5f0f221292d2 |     
powerpc64le  |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/e98ff02636e463cfe5b865b3818334a76604e82d |     
microblazeel |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/44167aaacb6ba75604d479e1d21b25445fe6f7bf |     
  mips64el   |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/776e76e38f0975526fd8bbc7f31444bb42a6c75e |     
powerpc64le  |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/5520691edc106c4103e43cd3d03e639115b0d36a |     
powerpc64le  |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/9f9363598e8c8a5f01d6b2a4ade2b7b2b3e9d1fd |     
powerpc64le  |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/4ae93d835cd647f8f8ea7822e15d3e5cef644f5b |     
   x86_64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/0cecae65c7e3e45da1e5d38c89e29c33363db1ca |     
   x86_64    |       fontconfig-2.18.4        | NOK | https://autobuild.buildroot.org/results/bb6d0f9a653505b3485c5f4051e361c7d14f8b9b | ORPH
   x86_64    | fs/ext2/ext2.mk:65: /home/a... | NOK | https://autobuild.buildroot.org/results/53451fabbbdc4f27610796b10376674395d1b92b |     
  mips64el   | fs/ubifs/ubifs.mk:49: /home... | NOK | https://autobuild.buildroot.org/results/a951cefff34cf6df6fd936b04bcf3171ee89a736 |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/a1eec39f00b5b43620295111b25ce767ec9f14a1 | ORPH
powerpc64le  |       gtkiostream-1.8.0        | NOK | https://autobuild.buildroot.org/results/c585b3a2c1fe53d67612515c9e0ce396feadd596 |     
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/659e9536aec66cbb0e4b07ac79524eea5360902e |     
    i686     | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/c4b67511e753ae75f7bf1615d850dfaf8da44704 |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/27b9bc4de61f538021cb801af9292cc7773ca481 |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/3f5c8d3434f391166149ea87d6d8657461ab4a99 |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/eee01635d3bd80ece2c58024321186fd52c6c3ba |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/cce1b49e42edeb299b91378ff3622212d75d3611 |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/30f1849cd37e82eff73e5941e6164db95d0b7b08 |     
   x86_64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/eaeb40f2fd47a5e4ee330bed6ea084eee340dda3 |     
    i686     |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/2fa01add52fd3d8ac3d8d087768f23fd9552fa7f |     
powerpc64le  |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/81210cae6dffc23f6bc757564d0c095b9a4a4087 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/366b2ff92daacea6ebbaf18bf7901886987734e1 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/bec6a7450d502b693eed45599f1f9ccdc4d0068f |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/a55e9b0545c20b93919d05140d93581c443fa4e0 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/2875e1c77c79b8f6082652194d30b8c83a2f1bd2 |     
  sparc64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/a0b120eec1d704b66a3f8aa2c02e819bbad92989 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/c03f913c80ad0dbaef2e63d5bdf832fc2b5cc48c | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/4aa7f1d80d698513c48c0c8a7120c947d65548ad | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/d7afe902936753d9f4a24d2f4d2591c2a7c5931a | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/f09fd40cfcbfca34ba51d4230d7dd924a6875de2 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/e3e97eb1027a6395c21c79a033003100cc42e308 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/743ce2cad4c7bb26626921414e13e86945326aee | ORPH
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/cfaaa8294a7aefbc513110d4efbbcf774d851b7b |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/c54bac5928bd0dee2af34cbbdd9f71b73683c4db |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/56323df2f5383233bbb3a3d4a69fa8175f2f9d32 |     
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/b46581d6dd53aa1306ba2e35aa188eb1ab8f0498 | ORPH
   x86_64    |          hwloc-2.12.2          | NOK | https://autobuild.buildroot.org/results/8030b69f0b3619028cb4a3ba21806fb066b45468 |     
    arm      | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/86cffad047393f720ff4c2a01e3108eaa49542de |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/0bb5a38e91df73ebca95603616b39ba433680916 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/4ea3f89533d09b6d2429820fcedad47e4d11763e |     
    arm      |       kodi-22.0rc2-Piers       | NOK | https://autobuild.buildroot.org/results/dc6d1830173c970ee9292ead42e805da2dff8115 |     
powerpc64le  |   kvm-unit-tests-2026-04-17    | NOK | https://autobuild.buildroot.org/results/b3aa66fa03b5e6a2ee40dd1fdd9cb13f72a3fb58 |     
powerpc64le  |   kvm-unit-tests-2026-04-17    | NOK | https://autobuild.buildroot.org/results/648977f1d417053210020747e9ef55fc5cb363aa |     
   x86_64    |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/cbd31402abbbff75e323a7e7e9dd711b746a0086 | ORPH
    i686     |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/8265dd8cc6a0579523a4c198b5e579fe0cf6fbc5 | ORPH
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/e74eb98da8421bee547927e7e857313f0b3d2ae4 |     
  mips64el   |     libcamera-apps-1.14.0      | NOK | https://autobuild.buildroot.org/results/66f2a1e83a4275c57619c4f32e96a780b831753d |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/f94ba7938b2ed177234a1bb7f50b0aefb70cfc25 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/cd1383d54152927eb88f9ac45ebe6ad81999ecc8 |     
  sparc64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/869956a4180bc707e5305dff0c4412147575f883 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/5befedfd092693ea21a09fca06697cbfbc644d5c |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/609e417bef980ff7ce1258078bd3dbebe0271597 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/bf7d376cdda9bdacc510e084bbeeabed084f2d06 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/3791042c29cc0b5114d94fdbd7365a1ad317b512 |     
  mips64el   |         libglvnd-1.7.0         | NOK | https://autobuild.buildroot.org/results/610609b7422e5128c70995934a96699c238c3911 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b37b0791d175a334c714fc4544f3fc97ad3f1788 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/c5c26ee1c4a495502cf78366239ebde633af17a4 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b5dbfde51209f269ec98272fabfc2834fb4e997d | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/20e3f1cba9b840a16bd91eb3e63c1ccd4d9e922a | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/ced395df6d53a5fdc71ab3083845f21b3f30a007 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3fad44b0d516dede15ea78385cb49328f5f5db3f | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/6b2935a68f2fa4a893a50864dded29af58e8c4aa | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/97bbe1b60db8cb478954fdea059a950b97870ec7 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/acd94308ab6be84dc5e9ab2b743575fd47c9cabc | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/29972ea3598fb18beff254df00426319793c14d2 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/937b16d0bf3b16676b514bc65ed0f7345e3d8004 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/f2c3873770040d9a1127dc78a88385755062159e | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b096678f04986f719d87f41eec0653c5df0e98e8 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/6a44703848d712b8b96543dead9516ecb3602b43 | ORPH
loongarch64  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/0b740ebfc0b85b18d1ac598efc9c8922f016167b | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/42161f5efcb4bf6248a98560c36b8314e1222de0 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/dace36700df0d2ebeccaef7cfd4722b24f659ff4 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/c42d1eee7da2f35f4e4cdb7508e8509bc4c62dc4 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/c7849cc2429923198107a7aff27ab9c09b22f723 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/da8931bc030f947c589e2f1e8afc62fd9e63b2fc | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/a5bcdf2c0f5336f4d4adf112973bc80eeb6cb288 | ORPH
  sparc64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/c355b0f5789ea8da6b2fa468cb8eb49bc99061c3 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3e254028e0263bb8f14f41f3571861fd68eaff8d | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/66cb9080d25c6ba52e9df7f3928b564171437f96 | ORPH
  mips64el   |       libnetconf2-3.7.10       | NOK | https://autobuild.buildroot.org/results/3f8d36bde70df37d75e93c152d42d60dd92cda75 |     
   x86_64    |         librsvg-2.50.9         | NOK | https://autobuild.buildroot.org/results/6887e74438b26c278506093462f446aaae828ef1 |     
powerpc64le  |         libsepol-3.10          | NOK | https://autobuild.buildroot.org/results/5c0278a0305378a540827e38c8babafc03e7d249 |     
  riscv64    |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/fcd1a8c677167e97e7a3e20ba6ebd865472211f0 | ORPH
   x86_64    |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/50025aeb8af8e1692e147c219634b6e68ef7a5df | ORPH
  mips64el   |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/2645be41dde913803d7145d341cb48b83c095040 |     
   x86_64    |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/c81ca6a91c0f288d8c601fa128ef5fe02ad95373 |     
   s390x     |          libzlib-1.4           | NOK | https://autobuild.buildroot.org/results/9df49c07a350bb1e42a85aa458427febfd7b63ce | ORPH
   s390x     |          libzlib-1.4           | NOK | https://autobuild.buildroot.org/results/9b01df6ee4ac59555cd5638ddbf47ec7c2c17fe5 | ORPH
powerpc64le  |      linux-6.12.114-cip34      | NOK | https://autobuild.buildroot.org/results/f79680889bba9461839d5cbb6a24f32050522502 | ORPH
powerpc64le  |         linux-6.6.166          | NOK | https://autobuild.buildroot.org/results/733fb335844aeca54510a433cc2f0c4add002bf8 | ORPH
powerpc64le  |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/de0094561047b31dc1461e6234cecd620ee7c913 |     
    i686     |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/6db2519e8a22016aa9e1cba05c47b8ecd50b5cc9 |     
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/601a588f52b6253fb68b48e88a5b0e1d4cb7f813 |     
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/9be81019430a212d6e8b89f9664390396e3d9bab |     
    arm      |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/2e425b2d2bbedc82783c913774f914187bb9a897 |     
   x86_64    |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/5fddab3700fa134419edbcb4115b58431b497c67 |     
    i686     |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/c1902c6b75d0d6e610bea2e1505faadd61cf984b |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/da97adad4f88bf3ce608ce2c495714b6939a0f4e | ORPH
    i686     |       openjdk-25.0.5.1+2       | NOK | https://autobuild.buildroot.org/results/32e89c53c947f5da0bb3021c0df4f7cbd313452d |     
  powerpc    |         openssh-10.6p2         | NOK | https://autobuild.buildroot.org/results/9c36f7ef7d4643dc8af719708074faced79db060 | ORPH
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/d50f755eb2e9acd746c9cbbdaeaaa0e32c2b681a |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/ef84175e4ab52005f6e5a58c400975cdae6415b4 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/993b9c80be2b9d43b0363205c6e29cc0cf70b1f6 |     
    arm      |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/50176bb6800dbaf6ac5275758e1412b900876c32 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/493abe25607809e16ea5d882f438d146fb96e372 |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/589cc6634bb7c2df7d96ab33368541cdf016d9aa |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/1a22ddeb392bcabaa0abd18f21e86ae652f76510 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e31c10228c6c1a06572e094d31521c6ff07107d8 |     
  aarch64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/ebf35eb27229013de195f2310c63b28ed22ded7d |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/4dee8ef2a1884f97de3cb04456d5f6f5216b4502 |     
    arm      |     perl-xml-libxml-2.0134     | NOK | https://autobuild.buildroot.org/results/4b37b895e0cfad623208fbcaedfc434c8813c1e9 |     
    i686     |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/b36fab3d3773124cbe2a991d4db492ef967a094f | ORPH
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/ed7b6163d5de1e98919cd3ca71ac9f0f4ed6264d |     
  mips64el   |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/a04d98a31974773d93645736d34120f82f8cd49d |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/6a4575d325de3bbe7d7c4e424e58af4a289ea097 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/3cc98eee5da876e2152a7eb983fbda2294e87cd0 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/e94065c3c591e8bd21020886ac7c28a64b1ad44a |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/62489d1d83a1509222502640deeb8dd9c714cf10 |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/3f1e593c77985787f85300716f3f6719c0ce256f |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/9fe40c3a00449ab781610e9428563ba713273efb |     
powerpc64le  |    python-dicttoxml-1.7.16     | NOK | https://autobuild.buildroot.org/results/96e377f84cadcd5f6968e122009fa036944ecc4e |     
  aarch64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/d7252df3250e28b38f973ee8e31aeee006a7a6ca |     
    arm      |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/9720ca0e2820af6703a534dd8994708e2bc56c5b |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/a4af5d66980afcb73c12c55cf54fd194b6fe48f1 |     
  mips64el   |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/089115d96dcac1a379e2077e9c597732cd9ac9bb |     
   x86_64    |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/d6652554920b53e4533b40681ddc9781d0b67aa4 |     
powerpc64le  |       python-iwlib-1.7.0       | NOK | https://autobuild.buildroot.org/results/2d03ea0701a87c9b45bae302e6d25195982484ce |     
  mips64el   |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/19d0953423fabdcb6f3e830d9df1f83258f20735 |     
   x86_64    |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/9e82944f229c0da8882b7e790d22915b4f1949b5 |     
   x86_64    |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/e6f678d8f2a7905a9d5f623a07c9aa2b95c9500b |     
    i686     |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/e939e7b4522fcc1ef68bdd2bb54cf70d0bb1c060 |     
powerpc64le  |    python-pyrsistent-0.20.0    | NOK | https://autobuild.buildroot.org/results/9bb385752af917abc3eae0c6a94f98aca3d7ef32 |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/0cba3031106ac7a59991388febb0d6e580ec52fc |     
   x86_64    |         python3-3.15.3         | NOK | https://autobuild.buildroot.org/results/43253d79e9fb95f39ccb06cd1e681e21dda80c14 |     
    arm      |       quickjs-2026-06-04       | NOK | https://autobuild.buildroot.org/results/7ce617027848e17ea029e61b4cad35949ca3e1eb |     
powerpc64le  |       resiprocate-1.14.0       | NOK | https://autobuild.buildroot.org/results/7e4f87896102eb772c023cba1850e583de35004e | ORPH
  mips64el   |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/12771f826ea28cf7b329d6eb695aa669cd4eaed8 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/3e5d0ed88d41c0a5aaeed32040f6b91f9bd45969 | ORPH
    arm      |        sdl2_mixer-2.6.3        | NOK | https://autobuild.buildroot.org/results/78f538efeaab53d95e98b8bf73c86dc9ec4c052b | ORPH
   x86_64    |          seatd-0.9.3           | NOK | https://autobuild.buildroot.org/results/2438db41cca4f2e5ec4644ad82ae5ae357b31b61 | ORPH
  riscv64    |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/94ec0850c36eb8d88be5d4a46c11ae7f43b331cf |     
  aarch64    |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/f4d9bf4adc95f159624fa52d5abd23ed2a69d622 |     
powerpc64le  |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/e5f41ad6e7afbdf0ffe276ee409a4fae78d571c3 |     
powerpc64le  |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/11f35332ce6a47def0ac81325cf306f50b4b01cd |     
    arm      | sunxi-cedarx-b8f52d913f7372... | NOK | https://autobuild.buildroot.org/results/f915ae1f082c6d8ca36de9057610387fbfbc914b | ORPH
    arm      |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/4bf53fd5d1836a76ca5e0afcebe315c56f4cd6dc |     
    i686     |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/9a29cd6a66a68fe00f7e69ffb19a0aaee7a9dc2e |     
  mips64el   |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/cd11b4c8ea1d672696a375f0dec2527dd8b02ea9 |     
  mips64el   |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/47177b1341a5e520ba8460300868ce4e89f0852a |     
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/13c4b9c40fb468876849c4fa6cfdead4758f8227 | ORPH
loongarch64  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/a230fa7180cf3770c53569a4c4e008bc363f9500 | ORPH
    arc      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/197a316bfe11ea53b8d7f999cafb93c7dc717cbf |     
    arc      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/015950063acd9920cf596c404e90f29b758ffbd2 |     
powerpc64le  | uclibc-ng-test-9f3ae35faad8... | NOK | https://autobuild.buildroot.org/results/6f714222b223decfd0c7b9b48c7180e190467310 |     
  aarch64    | uclibc-ng-test-9f3ae35faad8... | NOK | https://autobuild.buildroot.org/results/21281cb1a0eb6b2b7062b9322accb1b8ccb2d61a |     
  mips64el   |        unixodbc-2.3.14         | NOK | https://autobuild.buildroot.org/results/44644747c44b06d38d363f206cf67ea9d8d8d35a |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/a403a3e86c4009d3d116b95bfd1f723cf0a44232 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/5bd6068e0ad4cd71b144bb15548254f8916e50c0 |     
    mips     |            unknown             | NOK | https://autobuild.buildroot.org/results/822be36d593173eca181a53a17d559a6a2666d33 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/320a7a7819f7e94959ef0d9b1f6127349ff2f767 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/7575c76cea6f5e8bf2d90f87056c2c8141b843e5 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/152edd119179866ab0288805265dbb8579d9468c |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/ff4901af21600d1de867368bb918594d2b2d4d6e |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/6f9a8a6d707c233bca7d60fa11fb994059b953c0 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/1627a95ec892e5f1608e962a8b7bc9714b12c753 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/c835d5ee7714f076f654a23628910d69c7d66d46 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/dcb68971565a016745fb0133c2c7aa26f2df12e2 |     
    or1k     |            unknown             | NOK | https://autobuild.buildroot.org/results/48caed0864624e672c5fcda09197f6a02a40e28f |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/413b11fcd1418adfa1b34546c73c5d1afcc5b101 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/11ec9d85bb2458328367b836bd9e20e464ab3543 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/bdd27c7b40e92f7875ed579286d3e305c8323f20 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/4856d5204473c862c8ad472cefd16db35abe3dec |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/db2ae6bff234b894326366f18c723b7f6c4f1ce8 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/1fe787178579ae940c982a289a76fef1b8a67e3a |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/31685dae65f1828eef2e46024e6c7f8a7bd076ab |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b0a24bd9431b77cabc985d1cdb225940007e2130 |     
 powerpc64   |            unknown             | NOK | https://autobuild.buildroot.org/results/b3840946ff1f9333c488399e0b3b8b45f0b22a5d |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/5ca313379d404a86ce006cb7366a46f993509601 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/6cbfabb719ea35ac65dcd0b2460c1e8f3dc22880 | ORPH
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/7eff5cdf88965e629514f8739e921585a8f318ee |     
    i686     |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/038dd4ed458e3eb8207101d0ebd31e089d57b608 |     
    mips     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/07017d585ab8629dc128c2a87e7c5f3b5c1584b5 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/ec9226b7e76459fc9d4ece6f56e20b1e6b39dbc2 |     
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/42954f99e14a657c3f41acc7ff918ab0a731302c | ORPH
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/21b0306ebc516ffc2cce9c19283425f15b275029 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

           gumbo-parser-0.13.2 | 1 
                    vlc-3.0.24 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |      gumbo-parser-0.13.2       | NOK | https://autobuild.buildroot.org/results/976092f3d7a6af32ee96f079f9d2f06b612483a5 |     
    or1k     |           vlc-3.0.24           | NOK | https://autobuild.buildroot.org/results/da294451e9381569836bd0bc9a4a95a47b78238b |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                 lcdproc-0.5.9 | 1 
      libabseil-cpp-20260107.1 | 1 
                   linux-tools | 1 
                    sbctl-0.18 | 1 
               tcf-agent-1.8.0 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/51a7415dea57a85c0c8f55312ea573d3b984b48a | ORPH
    i686     |    libabseil-cpp-20260107.1    | NOK | https://autobuild.buildroot.org/results/fbc4d282c88892732936e2f7150d46e8a10da740 |     
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/bc816328ce42b9e5e3460474b41af72ddd082bb8 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/a6a510aea75c83f8f42ca171b1e420e91ceee802 | ORPH
    i686     |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/fec35c88cfcc2815dfbebdf09d409dac42f27474 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/2a8f1a50c1f0655a93612df239cc2166129f8e06 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                    basu-0.2.1 | 1 
                  dpdk-24.11.8 | 1 
              dropbear-2026.95 | 1 
            dt-utils-2023.11.0 | 1 
                  gensio-2.5.5 | 1 
            host-go-src-1.27.5 | 1 
        host-python-lxml-5.3.0 | 1 
              host-slirp-4.8.0 | 1 
                   iotools-1.8 | 1 
                  iozone-3.508 | 1 
     libphidget-2.1.9.20190409 | 1 
                linux-6.12.123 | 1 
        ltp-testsuite-20250130 | 1 
package/linux-headers/linux... | 1 
                   perl-5.40.5 | 1 
toolchain-external-linaro-a... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |           basu-0.2.1           | NOK | https://autobuild.buildroot.org/results/6452cc65e1f1561ec12de3f10a291c0a0c8631d9 |     
   x86_64    |          dpdk-24.11.8          | NOK | https://autobuild.buildroot.org/results/775b4e5048c924f7910c0a7ae77e6b42a437b946 |     
   x86_64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/0cdd09dc439159271137d71aa68b344a93f354b1 |     
   arceb     |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/fb3068c8eac9054a042c565ed1cb464235fb28ad |     
   arceb     |          gensio-2.5.5          | NOK | https://autobuild.buildroot.org/results/8116bdd7846bae87f2c3651d081320f3c609644a |     
    arm      |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/67a7efe0c1cfb2c206174922d8727a96f99d5f5e |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/b852aae169b0ebac1aba97094ec9dc50c0b7ece6 |     
  mips64el   |        host-slirp-4.8.0        | NOK | https://autobuild.buildroot.org/results/60543fa1ea0714736899e697fe4e91a8d08ee978 | ORPH
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/5537739699f592a5c0929b04b9cf1dd7c8c020f5 |     
   arceb     |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/7bb2aa67a79d798559386de72affb2be3e7f90a1 |     
 aarch64_be  |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/fd113c4010e3036fe8f520554c685a74aaa3c444 |     
   x86_64    |         linux-6.12.123         | NOK | https://autobuild.buildroot.org/results/13bd824201ec93512570761ed4280697c4bc6088 | ORPH
   arceb     |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/21c80fb203b60dc36a9d215bbdc70fe10e09fd99 |     
   x86_64    | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/2687bfbf7066009b67ec0516f1d5e19bfafcc2fa |     
   arceb     |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/d3f389355098761d762eadbfe29e2e3bee848cc7 |     
  aarch64    | toolchain-external-linaro-a... | NOK | https://autobuild.buildroot.org/results/dad735d91265fa9b5c329a77bda699014f06cb67 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
