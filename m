Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1DE606A32F
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 04:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DM7s7mOz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHeFCrbs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D63FA60651;
	Sun, 20 Dec 2026 04:32:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8fTM43mY2Tto; Sun, 20 Dec 2026 04:32:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC6F060644
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797741142;
	b=PmOUCmaR43mg7hRdjlzDlLCavb24zRNpZcHv1cblBCG/PAWZoRMhp+qnc16ho4MEriXo
	 w9yoeBR+jCQ1XZf3AKhviZqnnxtTllYPOlmmU7rTz8ounL7AV2iSjzjkvVydlPGVWmqqu
	 lsNIugDfVB0h8AZ0MYmFyK0rP42HnstFfs+F6VDj0vM6ztv5SNPSgblghZDPKRTZxSKd9
	 8KczIJA268GQlrYNN2DnSIdYNtYjOjs406fyO9fNkcLBvGiRuOK/iURygyhRGQ32wJmGa
	 Bwg329ndpiT4JQxUT4ICh1fZpXpAva7KsvdIC61jIpFBZ1mLZ3Lrfje3DNu2r5uzWaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797741142;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1+YzYPJ0O605r9LLdvvCD2n5KZc3Eta5h3AqfW60vDU=;
	b=WG+164wyI6SLoNuL4xSW2SwA1IbXeHg90J4YlXLx2ifm3Fy/MusU0YwKAcXx2vF6URHv
	 LTZONcco0HXviJOYi6CbN7HeIph76OsExhT8bbCxJnpVUUmnzYj3pnvngLF42ac7xSL41
	 Lx9XbME0M/DlTSIKydwyPdPEt+Zlh6gGCKyv65umdioDXyRpyzZM0qnZkYlVOi57nBZKY
	 x6/SesHbVBjrjXYXIYuO1gDnU5j9Z7ebhC2FwdgLfPngqyVArQe1iSjjnjxf6PpR1q87Q
	 j72SfC7jM41qDhhDDudclv8/72RFTm2aDMZ01tw1TmZBtyg4RGGde4XCWAff2iYvwSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHeFCrbs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797741142;
	bh=1+YzYPJ0O605r9LLdvvCD2n5KZc3Eta5h3AqfW60vDU=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DM7s7mOzpf4/Pfayk9LZouniWSl/cgEzZIp9At8ziRnBPkw+GRodx57vQNKV37L3Y
	 +ceNxqzMuN+VBFOxDIZEdP48djlBMb2SrElAOk0cVO6qAL9qKghfiQWTqBZK6v6paf
	 wgZ8RJR7S+X0jMM5TNBrarKARhAvgomKXL9EcjfKW5vAYJ5MoI8kOVZqjMCPM+bnjF
	 mWuVEbfhVHUfTdj4Q6WG+auiFjy2/SsT0UHdKZf76f6NCHjmO1fAndyp4JvoMOXUCO
	 XBazWgSkDZyVFd6o0nJngcWiGK9wZbnVjo3wdH1x5+NfDMnSpIG9/Q54ZayKdReckq
	 5xS8snNTX9GSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC6F060644;
	Sun, 20 Dec 2026 04:32:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D9D0111
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 04:32:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 341BB60644
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 04:32:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SK2cUscsgk9H for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 04:32:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 780D060641
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bHeFCrbs
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 780D060641
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 04:32:19 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so22638255e9.3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 20:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797741137; x=1798345937; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ILyZxhwZnbxH/DU3N2wuz7HLblX2gLJndl6yYJ0XgqE=;
 b=bHeFCrbsePtQui8YiPwA9RYlr0yeiydnV9/qP/gmf66HWyma7DBMbh+Yfbtp173uAq
 ZNYz1o1qAZKgaIVkIC10u0/VEFdJQHzRwE5j3Pyc9X87++OGWku9VHtg3P9Im+JxxNCD
 L2kFEn8cWQGSZaw07jqpl7Zfe22ntCohX8VW37AJKwpHjO/ZFCK7x+6IaKq9+1rTlvCO
 sZM+X8GENk03htIGTnDkLdpvwEv0gzf7ibwhP/la3i9t3siqomcmXV2IH1XYBzrcgFFq
 UGxkVETc6KYGeObgygxrUFJi7q+H8wtkI3Z91Y9hcxyjdyFtIHvEb/qhE3UocN2yJJAU
 msKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797741137; x=1798345937;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ILyZxhwZnbxH/DU3N2wuz7HLblX2gLJndl6yYJ0XgqE=;
 b=Xn2bVQpGOBw6dt8jLfnqSXRo1O2MZSKUTXgaxxkr/lQCXnxGxBCTVDMPNHyJaZTy5k
 Dk336VaDHVa0LVaA85wWLEUDr5n3hUOoaw8JGKWqEzAEc0CKeg3GdSSLn44m7ltvfsES
 AXFTulEs1SVayHXhXZD6eeA0Z1V6lTcym3GQ2ZlD0Blj2MW+diaFISiu2+IEFOR906D9
 NO3VAen41CJ+2Z8fgU3uKCoI30gCs/jhlMXcy+L8Iq+BEDj17RN1m6Ew2aW2j5McSs5e
 SYmykNv80r8QUhQ2dYly2M4/7KkPui4g1dVFJ+NIz0Q916k7gLY8XjnhCXBjfIJluCB0
 h9wg==
X-Gm-Message-State: AB4q+uHMBxYrm3DCJmHqsGLBZiSRGebJNWQbaFyYKtkVh7aiyBDnp3Cr
 vV6tqpr2WIN2WC6Oku7NLBON7tBndWukMdSYfQO6J27aN8iNLtcz1men4aB4hGeG
X-Gm-Gg: AZFdTZcZWyts7xrcFwyFIG4B0G0iznf5axvoTqsxUpr9xgR5Kq4GhclAlhrTNHG+J1W
 9bq3F2MJKpnmX8NKP9txV780MZs+UujurY3sTrnQCzYrOrvjAl/PuHUPDtZ5NVHeIz5UWHi/Ipi
 l/WXFw3ag86DJIgFO8n+Aoq4yu77YkfMrPkGG4rIYnhEDZuRDF77yHbJsFaT6LQLmbHnI2543VZ
 OFAPuxbKsH1HiNQBIFqfetuuIILjJNUGR9rvc36Wiyc8IaKZwh0eQUweLPUgPvh2mS6gX4PzE2d
 P6lHTVfJ69OQuvahp5nalcHuy/K9WWWVsXnHPCySfyEFTL8/J9bO5Ce0GOfttcZqbu5if1Nnx6X
 HOW1Yp1Ts3EAMc0N3ZW7CKfO0tLNM8styXpVEoJypTHfxtBYaO0Sgl4Obc+rdzx4f/dV7iM2pe5
 Tlz6m8aAviYCYBd0tewQpN4nLICnqidNu83vp/kpCl8PPnTlDhep2miEGABrGhn+DjI8Fv9lZRZ
 9bY5RwPyajN8DvkyLNHCgU0pUXu4YymaT1U8YOFT9jvYFtOI69l4qBa23ZdY3m2DYqoscVskkZ5
 dnDnzH2SWspje65cDWh8UCnedCUULRJ/MQDU8/m3XaPPi6ChY8/6JA==
X-Received: by 2002:a05:600c:198a:b0:4bd:bca1:ff60 with SMTP id
 5b1f17b1804b1-4bdbca20643mr9353745e9.30.1797741137197; 
 Sat, 19 Dec 2026 20:32:17 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm62152325e9.9.2026.12.19.20.32.16
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 20:32:16 -0800 (PST)
Message-ID: <6b275a50.f58459b5.1849a8.f05e@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sun, 20 Dec 2026 04:32:16 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-19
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

Autobuild statistics for 2026-12-19
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  8  | 15  |  0  | 23  |
  2026.08.x  |  2  | 10  |  0  | 12  |
  2026.11.x  |  6  |  6  |  0  | 12  |
    master   | 37  | 67  |  0  | 104 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 6 
            host-crudini-0.9.6 | 5 
                   perl-5.44.0 | 4 
                host-tcl-9.0.3 | 3 
        python-asttokens-3.0.2 | 3 
             host-libbpf-1.6.2 | 2 
               libglib2-2.90.2 | 2 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 2 
                rdma-core-62.0 | 2 
                safeclib-3.9.1 | 2 
             alsa-lib-1.2.16.1 | 1 
                  chawan-0.5.2 | 1 
              containerd-2.3.7 | 1 
                 crudini-0.9.6 | 1 
            cutekeyboard-1.7.0 | 1 
             dahdi-linux-3.3.0 | 1 
            dt-utils-2023.11.0 | 1 
        edk2-edk2-stable202608 | 1 
            gdk-pixbuf-2.42.12 | 1 
                   gvfs-1.57.2 | 1 
           host-cryptopp-8.9.0 | 1 
            host-go-src-1.27.5 | 1 
  host-python-zipremove-0.10.0 | 1 
          host-xfsprogs-6.19.0 | 1 
                 lcdproc-0.5.9 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                  libffi-3.8.3 | 1 
                libpeas-1.32.0 | 1 
                linux-5.15.227 | 1 
                   linux-7.3.9 | 1 
        linux-headers-5.10.276 | 1 
                    lua-ev-1.5 | 1 
            nodejs-src-22.23.5 | 1 
                 openmpi-4.1.8 | 1 
             parsec-tool-0.7.0 | 1 
                  pdmenu-1.3.6 | 1 
          pkcs11-helper-1.31.0 | 1 
         python-dateutil-2.9.0 | 1 
             python-fire-0.7.1 | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
        riemann-c-client-2.2.2 | 1 
                 rtl_433-25.12 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
                    sbctl-0.18 | 1 
                    xen-4.22.0 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/54905809503afa2ae97a54f378ad7f0259a8fc67 |     
powerpc64le  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/e09eaab968d2619bf9eee722132f7e0227ea605a |     
    i686     |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/625e092c94a714dbd43cbee97d84c149e7acf3de |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/c3abe9e4e626e1b12df2f1423f80137b76b59945 |     
powerpc64le  |       cutekeyboard-1.7.0       | NOK | https://autobuild.buildroot.org/results/bdfb24b0287a80e737b7c49617e8047af565bcd1 |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/350459b6a72e5442038dce51f625697b72f0e4c4 | ORPH
powerpc64le  |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/44d9c9fbb29ad9f1fe6f284178164de0c06bbbac |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/a67c1b84e5e61fd706d703d491ee1711003a02f5 |     
  mips64el   |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/b06d7b2814d7a4ad27f2d44f58b4de4b12076429 | ORPH
    arm      |          gvfs-1.57.2           | NOK | https://autobuild.buildroot.org/results/44af73fb0854335b26608ca3692a2f7f63418064 | ORPH
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/74a254411f56e5eb961078e2b43f1e1ae492869e |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/8505d7d02e7e147811d2833484cc7fe3029de6a5 |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a20b8278c84b990dc0587837f4c2c6925f873abe |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/302752f05d3de85c6e1aa8832141027466e17a5e |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/3c204a7325c98a2f90ee9fca636386cd51c5c59e |     
    arm      |      host-cryptopp-8.9.0       | NOK | https://autobuild.buildroot.org/results/e245baa834bd090945ecfa022094425d3728a90b |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/fe495eb0143fd48bbe35715cbf9a0c5647c84f3b |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/d3970391b24b32419806a0d62e6d58a42650dd99 |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/155ef42bfe182aa4c589219a4e0dc014f1cb7b5c |     
   x86_64    |  host-python-zipremove-0.10.0  | NOK | https://autobuild.buildroot.org/results/4715ffee7af8b8c6a9aa6b579a49c47a2b037e22 |     
  aarch64    |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/83bdbf4bc023992bcd1e958e2cadec2ae4fd96b1 | ORPH
    i686     |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/0e9810d81cf91108ac6fc2710e6e1963bb555aab | ORPH
   x86_64    |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/b17f26140a8cd3286eda6865b541590c98c0ee8b | ORPH
  aarch64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/feda3ffca9713bbda702c90689b365459b35ce94 | ORPH
powerpc64le  |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/dd45da7422d55718bb586ede14f4c3a87cc269c3 | ORPH
  riscv64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/3753107808bfaa0a10135d46f7171cb670e06924 | ORPH
  riscv64    |          libffi-3.8.3          | NOK | https://autobuild.buildroot.org/results/5b2e41e4834cc35c35b04d0d6ae5a9865cea2454 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/d5b1c598baaa64d707749da4211f2e61f0a80366 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/91929ce6a2d6b0baf92cfc690b652659cdd17b67 |     
loongarch64  |         libpeas-1.32.0         | NOK | https://autobuild.buildroot.org/results/0d15b8107f3bbbb65fc103789408541b122ea52a | ORPH
powerpc64le  |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/67788310389a6f7946ffb7bc0e81d1b701082f84 | ORPH
   x86_64    |          linux-7.3.9           | NOK | https://autobuild.buildroot.org/results/700c44b8e05078eb9ba9bb9fceba1869e95ed412 | ORPH
  mips64el   |     linux-headers-5.10.276     | NOK | https://autobuild.buildroot.org/results/2ad63efbdfe1c0afc8b93c572e20cf38ba3351c3 | ORPH
  mips64el   |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/4cd56303770f9e7bfeee6520b9a8b74e84be76c9 |     
  aarch64    |       nodejs-src-22.23.5       | NOK | https://autobuild.buildroot.org/results/48d549a0f6539574c9bd9c54bfec8729f979af47 |     
    arm      |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/23d14506065dbd472067c82fb2f360c99373805a |     
  mips64el   |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/563394a0312ce8e117cf37f9b1132dc2cbf33d70 |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/0062d9e5549e26323e404bb972961a4ebd493b3e |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/b2676841d81f0092edcb642386cd76f775ae6921 |     
  aarch64    |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/8c2d7169709a1b0a95e74da7adc64348ed7530bc |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/b36516ca034488ca8ab677cc5334da55c52c114d |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/253f079d8ef13428a7be4eb62a723bce567bd066 |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/fe12ff3909c40e3445d02cade299cf20b4a17f5d |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/4a5a4e16e812a3850e04af0daaa55fcf3cb9eb08 |     
    arm      |      pkcs11-helper-1.31.0      | NOK | https://autobuild.buildroot.org/results/4927901ba61cf219fb0004ee3e4735ba15d0dbaf | ORPH
   x86_64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/bb5bc6dc805fcb5eb9a0e51e2dd594d526926158 |     
  mips64el   |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/61bd4630744fbc0bc48a6f76e48af2f65a6158fe |     
  aarch64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/6fad09732bd1dcfaf544052fedde8f4c0826346a |     
powerpc64le  |     python-dateutil-2.9.0      | NOK | https://autobuild.buildroot.org/results/7287c264b551fcba99d6b49edd6d19694f79e937 |     
  mips64el   |       python-fire-0.7.1        | NOK | https://autobuild.buildroot.org/results/be456be49c1bdb4a274b5a689949c05997522bb3 |     
   x86_64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/3b129a5a7d5b53740d2966dfd82976f3d1011854 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/0d62d8722c27267f74a0641bc224f705f7289f90 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/1d1c98f9126d980e65d9c6b50b6831997e2a77d6 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/b982c91d9790eef22de531e0d3b1801c6dacb233 |     
  mips64el   |     riemann-c-client-2.2.2     | NOK | https://autobuild.buildroot.org/results/b58b3e30d3d9fa832df252d7d0b321f04dde1711 | ORPH
    i686     |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/0559a2bc5e555cb46a28c84201533ba2e01f7d1b |     
   x86_64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/227c5e9d74897ff16a7b143d498942c2ff1a9963 |     
  mips64el   |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/134a282336afee2d1cf9af3a83003fd4111deb1d |     
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/f7d89dc7cab6481d2a4723b5064dbc70caea4a6b |     
    i686     |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/863d33140d27885233e950495eb45e1fd0b6bf07 | ORPH
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/46e09bc5342bdd73bed6d6a822f6706bb694f9ce |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/0d150a2e2a0c99a124fd2cd60e9521c549b36eed |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/0f82400413c73468d4059f3c0d2c210b7a342ebc |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/02ea6bef388a4f79c88f085cce471606eb1da7ba |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/dcbd2d5ec4c736828cc8428b9f3dcf3fd605144f |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/f79255eb09e19f9b5306a5d160bbf26d009769bf |     
   x86_64    |           xen-4.22.0           | NOK | https://autobuild.buildroot.org/results/46892990bd433013110470d94dd5d05690c57a5c |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                  xxhash-0.8.4 | 2 
                 glibmm-2.76.0 | 1 
                   perl-5.42.3 | 1 
           sane-backends-1.4.0 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/c9c4806a6aeb219cbc1ddebb249fc573e229cc2b |     
  mips64el   |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/6fbd659d0767223acbceecb59d6725738fbc22d7 |     
  mips64el   |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/7ed7f97d0867e9af6355f580742efb78e87cb575 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/33965387a98d6f31d98736fc2cec3beee736f891 |     
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/4a1209a3a36cb548139ae31dfc33f1fb3d3211a4 | ORPH
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/1a2799d3db6ae792f68f9a5e9385d539edb545a5 | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

               pcsc-lite-2.1.0 | 2 
 glslsandbox-player-2023.04.05 | 1 
    host-mender-artifact-4.4.1 | 1 
            igd2-for-linux-2.2 | 1 
                   linux-tools | 1 
                  mender-3.5.3 | 1 
                   qemu-11.0.0 | 1 
                   seatd-0.9.1 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    | glslsandbox-player-2023.04.05  | NOK | https://autobuild.buildroot.org/results/cc1e4edd38f4ed88905eebf05254f8b7861244e9 |     
  mips64el   |   host-mender-artifact-4.4.1   | NOK | https://autobuild.buildroot.org/results/9a2d5d0974af9b7abb9ee1e3d7cd86c9a106897a |     
    i686     |       igd2-for-linux-2.2       | NOK | https://autobuild.buildroot.org/results/48fdf1a704ddcae739305f990b93fa97d7874be0 |     
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/6b80a7c02f78f90472cbb4e1889d9cdcdb3a9f3d | ORPH
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/b974d9606810962ebba1b3e6f55d052765adf575 |     
  aarch64    |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/deef4fbb0febabe3c930a097e1f6099d8097708b | ORPH
    arm      |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/f5a56fa7b00a118e259db9f1a239b4c3c846454e | ORPH
powerpc64le  |          qemu-11.0.0           | NOK | https://autobuild.buildroot.org/results/b43a5c5c54726dd1837fadead60a6d830ec70960 |     
    arm      |          seatd-0.9.1           | NOK | https://autobuild.buildroot.org/results/49e36ff8039d9e68be6ea868067c5ef6a162864c | ORPH
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/c0d81b79acf7a062e9cb2888e779538d66934cde |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                  mender-3.5.3 | 2 
             batman-adv-2024.4 | 1 
              dropbear-2026.95 | 1 
            dt-utils-2023.11.0 | 1 
              fftw-quad-3.3.10 | 1 
                freerdp-2.11.8 | 1 
         host-gcc-final-13.4.0 | 1 
    host-mender-artifact-4.0.0 | 1 
        host-python-lxml-5.3.0 | 1 
            host-skopeo-1.18.0 | 1 
                  libva-2.22.0 | 1 
        ltp-testsuite-20250130 | 1 
                memtest86-7.20 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |       batman-adv-2024.4        | NOK | https://autobuild.buildroot.org/results/2d86a3c5d8bd7a4c9e8fed7bbbc9a7484421e457 |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/ba02d9eb5fe54b8c764dd0ed5b2149f5d0d61aae |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/f7585d299e65ea23bcc0fe4f760b598438dea544 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/d06e62706c0c794505f8f4dba89fe1f182664278 | ORPH
  aarch64    |         freerdp-2.11.8         | NOK | https://autobuild.buildroot.org/results/9a3d8c7e359b7952e9a1037b9847497e711a9000 | ORPH
   arceb     |     host-gcc-final-13.4.0      | NOK | https://autobuild.buildroot.org/results/3fa8ca84a87a65ece8f9092e2f255dea2f755eaf |     
    i686     |   host-mender-artifact-4.0.0   | NOK | https://autobuild.buildroot.org/results/98655fb559d114dc36f07d4821417622ae062657 |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/4651abe100076e2cde86a75312ab9e96b70e2cf3 |     
    i686     |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/e7e7fd5d034985c5b1fe41ac221f35ee229bdfa4 |     
  aarch64    |          libva-2.22.0          | NOK | https://autobuild.buildroot.org/results/a7ebbde9db1d71d496d629262dc224e7eddcb869 |     
    arm      |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/3c6cab4484c930ac5115e75f03b8a2b699056644 |     
    i686     |         memtest86-7.20         | NOK | https://autobuild.buildroot.org/results/1addb7d53572cc134afb304a90965c4f0cac4b66 |     
    i686     |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/dda2e7864eb16e298d6706a512847e13a6c7975f |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/3b0aa68064c3debea25989e1faa58802d938ac7f |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/9ade96a98c9dff75e8eb696cdb1de72aee5a7437 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
