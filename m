Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576A7606A683
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 04:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q5rih1og;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rp9IprKs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F1FB80839;
	Sat,  2 Jan 2027 04:27:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mcazwSM8L4eg; Sat,  2 Jan 2027 04:27:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF41A807DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798864040;
	b=aRuqp3t/xUbowWHnp5iG+bfkUgstRQhjdia9CVXffei35FbTzwMmpVOen3kfP7FY5nwa
	 Yl6JSeLnCb9lv2iNVidcNxovV9C7wJskQpZbs3/4hzR1kNu5OiMIFaGi6C/UdcUxf2ZU9
	 MGnO++JQCivCXV8omcCN/rUZww7HVhyGSYkgyy1XtXWMoCxjKZS1Hoxvnc6y93z8x7Hwm
	 cONSMkV5ZApmdAjM9gQV8/r/LVafdjwNADFoq/u45L+N2Tq7WDsWtNsnvZ2OkRCkGbTdU
	 1PvTm+3FGSn4vnQHn4Ki7hDpQHNatpByU+jWaNtF4p3p6am0MKlIF9Do230mwrPdffg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=v0G8G0b/AtiGmTf85BF9LIgUCWimZNNEGkFqaRDmqBU=;
	b=d79I1xc6DRZSvY4GWffa695Itp9wkYG18NaW6sjg8yJsii3oOfikwoE0NvTaqkR1GsiC
	 rBTs/DJ23+dDo7mTIXiTKo184adfzV/MUyTpx/AMl+2zNkghs6bVKNE80lDjUGHDsvZyU
	 dCmu4ORc85IoD3WUd0Ln8MqeZLpiyHDAyt+zce0zfEMi2SznAd/PtKSVTam1dMiXsBGXc
	 9im0E3EUFI1QyV+gS4RATfjfzfAP5tZAGUfCVwte/8hw+1Uz7NUsRm83Q0rZgbB6bUjNN
	 lzx1BrVhX6FOcAWxpn9DW3fPzd+qpzaUfVsHLDvNR56LZEUFsE+WXqAh/H/wvr11Qzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798864040;
	bh=v0G8G0b/AtiGmTf85BF9LIgUCWimZNNEGkFqaRDmqBU=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=q5rih1ogA7ma6QLWX70mhiXIcIipd8OhdRXzjQG7marKgvuNQyBfad9gKKNBY0i7n
	 j0FADOI/SRLZFmwPyhskQEbEA6VxiUPxc7sfxfW6axYkQlrvHJfD1O26sTGw62zKbg
	 ZqO89tE5oGbyt3V1x4ZBfrPyHeMzjeOWOwGEvaUrSAijCU4gUsUKg0M1CkD8Fq06cI
	 kAK5Kj+LhzbFUzfnvr5TXt0HVjiURG7B1ZZnOb7qUjgjVUrDXdBl3zQiT1VMoxOtUP
	 2eeUch5/3lFUsRMLCpBA3j9TY1Zm+BTTcUZpj4WHIpcf6YlA5YjR08M2CQb97usi0u
	 WhWPESNfpb8YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF41A807DC;
	Sat,  2 Jan 2027 04:27:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B689A106
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:27:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C8E440726
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:27:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUoICvg8GGxp for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 04:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0004240742
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Rp9IprKs
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0004240742
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:27:16 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso39339585e9.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 20:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798864034; x=1799468834; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UH5CIM0nyFG6RJKJTDNCpfzr8+lBLpa+5qwhzQpydcY=;
 b=Rp9IprKsb12beA2t8+h/R11S531bTO+D7NTXxoedVCkhdvlZLQlnLS0i9ysscD1Tu3
 cbb8RwtXA5dApkF3wj+1yMELtpEqS1tnW7tnZSXopMIvAWY7sV9WXhG0scckTqbUY1S5
 VDLn+A7THsJ3LuUmAxNUVhqz6Xly3FXnpCW/VUgto8k2SEWhFC9massN56YRmJeynSgI
 3Rwjbi1rYI+rDITeEoZT5dzY6I9+uMETlGLb/234rzFB13F6rYzTJtu92CHeeJNGcvnj
 2fpYUn2my4f9IFec6PtL+MycDvdM2n4NjWk289ytFjorlqtUQl9eQxw0K5hh5qwEiw31
 khBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798864034; x=1799468834;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UH5CIM0nyFG6RJKJTDNCpfzr8+lBLpa+5qwhzQpydcY=;
 b=taCCS77ezAGv1Xrpg1HCpHu0s2t3QQxBMP1l9mtC6z63fE2rnYBQwQeWFbGq3jdt4M
 dUbzxlw0e3hNV6hsiBkF4aRZMD3hbymJ7oNaB4HZAECNy0E4FpqLHdpAtBNBOZWg/CDR
 n1KawgMwdKCZC1vd2R9BfjZ/3uHmCuh9VshsVTM5rM0A2COs7hzmeVmD+rv3rs4cJV8t
 PytOvp0HgsNoD9x/2Y/RW9XLwvyt939p24dM3lyNT7vAHhh5fhvvtkDHD6jR5Iz88If8
 QV8DdckdIPfeyAX1ZRtxjH7s0QcIVObNJkKOpdnqRJ0SySLDeMY9FsMwPFr4YIKvViUc
 lqOg==
X-Gm-Message-State: AB4q+uFnZUlEcM5KlJt3Yayn7oGCiu5b5O+LrmQ5RhhxpbsFUrtcaNtf
 VSWruvHolvg4N9ne3LMhidnaj20hKucA/oqw2g5ah8/2Qq7MuvTh+KNCdahHqEC0
X-Gm-Gg: AZFdTZc6B7DHktP24ZmxoT3w2xiAtNMNxBgO5aZQHlKaupDelltyGueQDHHO46hGedK
 5OtRFyhjwsiCjFsC/FLsWXV8bfLggRi0ZS2qDjAM7XOVAcquyxvLJqLIPVJ6uC4lAVK5jJtWf2x
 MMd/KQFzGI6MFbmwCUZUTrZ6eIEaCSufICl1itr12lfUcZFti9mciuTK0Sp3OBM8L2JwZuskQgl
 unczR0zHmQ26UFRwT9KA/hCJgj+sBWcFG8CZG/1V3eYIZ/XT/21xvAwLVSIchF/YmiORntIQzep
 /YEq6SuHRTykBzxK8YMaQFPagMTk6faNlfC+izSE8SNzVO7SUO5+b1MCOGAJ8jQDA38THfFJJg4
 1auiaeKF7Or/TkAf7Li36yDYNTqEBxVRjqoVKyTnSpZavlRWp3jDw8l9CA0Ai7w6lozdwNHd6ZH
 I4zWsUYORQjBqGusY4S0uQRZmkOQ81C/adSFVoVKhbet+5bW9QHZY9UM8PRgtPxoSnm6fBzGPow
 nESJOovqFWLe/ciNsU4lUxWtc1Log5ycfYuOe6I0AH3gMK1BnZ7tKtPAs802rUKCMAfelY/aIsv
 9WxANK758lEEpJrzdZRGZTg6+08Iv+mQ6vXjeuDQn3kia+E6mxAqBRwiGRaPSWHbyDJryUqV2Q0
 =
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id
 5b1f17b1804b1-4bf4883874cmr93348695e9.31.1798864034196; 
 Fri, 01 Jan 2027 20:27:14 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm1107005055e9.9.2027.01.01.20.27.13
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 20:27:13 -0800 (PST)
Message-ID: <6b387ca1.f58459b5.1849a8.2311@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sat, 02 Jan 2027 04:27:13 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2027-01-01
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

Autobuild statistics for 2027-01-01
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 10  | 19  |  1  | 30  |
  2026.08.x  |  4  |  6  |  0  | 10  |
  2026.11.x  |  1  |  1  |  0  |  2  |
    master   | 80  | 168 |  0  | 248 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 14
                 libmad-0.16.5 | 7 
             parsec-tool-0.7.0 | 6 
             host-libbpf-1.6.2 | 5 
                   perl-5.44.0 | 5 
        python-automat-25.4.16 | 5 
           at-spi2-core-2.62.1 | 4 
                host-odb-2.4.0 | 4 
               libglib2-2.90.2 | 4 
                        chawan | 3 
            host-go-src-1.27.5 | 3 
            host-mfgtools-0.02 | 3 
          host-xfsprogs-6.19.0 | 3 
               linux-pam-1.7.4 | 3 
                    atf-0.27.1 | 2 
             batman-adv-2025.4 | 2 
                  chawan-0.5.4 | 2 
                     crun-1.24 | 2 
                    dpdk-26.11 | 2 
                 dtbocfg-0.1.1 | 2 
host-google-breakpad-f49c2f... | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
               libunwind-1.8.3 | 2 
                    lua-ev-1.5 | 2 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 2 
                     php-8.6.1 | 2 
                   seatd-0.9.3 | 2 
                     acl-2.4.0 | 1 
                acpitool-0.5.1 | 1 
               aircrack-ng-1.7 | 1 
             alsa-lib-1.2.16.1 | 1 
                  assimp-6.0.5 | 1 
                   bullet-3.25 | 1 
            compiler-rt-23.1.8 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
            cutekeyboard-1.7.0 | 1 
             dahdi-linux-3.4.0 | 1 
                   duma-2.5.21 | 1 
              e2fsprogs-1.47.4 | 1 
        edk2-edk2-stable202608 | 1 
                   evtest-1.36 | 1 
fs/btrfs/btrfs.mk:55: /home... | 1 
fs/ubifs/ubifs.mk:49: /home... | 1 
                  fwupd-2.1.10 | 1 
                      gdb-16.3 | 1 
            gdk-pixbuf-2.42.12 | 1 
            gstreamer1-1.28.10 | 1 
            host-binwalk-3.1.0 | 1 
     host-ncurses-6.6-20251231 | 1 
             host-rust-1.100.1 | 1 
         host-ti-cgt-pru-2.3.3 | 1 
                  libbpf-1.6.2 | 1 
          libcupsfilters-2.2.1 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
              libgcrypt-1.12.5 | 1 
          libmicrohttpd-1.0.11 | 1 
             libopenssl-3.5.10 | 1 
                 libqmi-1.38.0 | 1 
                 libsepol-3.10 | 1 
           libsoundtouch-2.4.1 | 1 
                libupnpp-1.0.3 | 1 
                  libva-2.24.1 | 1 
           libwebsockets-5.1.0 | 1 
                linux-5.15.227 | 1 
          linux-6.12.114-cip34 | 1 
                   linux-tools | 1 
                  ltrace-0.8.1 | 1 
           lttng-libust-2.16.0 | 1 
       matchbox-keyboard-0.1.1 | 1 
             matchbox-lib-1.14 | 1 
                       nnn-5.3 | 1 
           oath-toolkit-2.6.14 | 1 
                   oatpp-1.3.1 | 1 
                 octave-11.1.0 | 1 
             open62541-v1.5.10 | 1 
                opencv4-4.14.0 | 1 
               pulseaudio-17.0 | 1 
python-farama-notifications... | 1 
          python-grpclib-0.4.9 | 1 
        python-mimeparse-2.0.0 | 1 
        python-mwclient-0.11.0 | 1 
        python-patch-ng-1.19.1 | 1 
        python-pure-eval-0.2.4 | 1 
          python-pycares-5.2.1 | 1 
                     qwt-6.3.0 | 1 
          refpolicy-2.20250923 | 1 
        riemann-c-client-2.2.2 | 1 
rtl8189fs-13bbdbc750bfaa37f... | 1 
rtl8812au-8ca6981f430493e5e... | 1 
rtl8821au-3eee07cb78dd0bc9a... | 1 
                 rtptools-1.22 | 1 
                    sbctl-0.18 | 1 
           uboot-tools-2026.07 | 1 
                 uclibc-1.0.61 | 1 
uclibc-ng-test-9f3ae35faad8... | 1 
           virglrenderer-1.3.0 | 1 
            vorbis-tools-1.4.3 | 1 
  wireguard-tools-1.0.20260223 | 1 
                  xxhash-0.8.4 | 1 
                 zellij-0.46.2 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/211bfb06295c019088d4eeb6f021d732971dd151 |     
powerpc64le  |         acpitool-0.5.1         | NOK | https://autobuild.buildroot.org/results/aca483b837c3bdbf09ee40b0dfd57e1f0c36725f | ORPH
  mips64el   |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/18e6dbeab62cd25d9455b165d7528dbae282ef59 |     
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/7bc601f11dd99c9efc0a2912027bf9ab8e47ffa7 |     
    or1k     |          assimp-6.0.5          | NOK | https://autobuild.buildroot.org/results/f45f1f834e703a089ee1657d2bbbd1348fb5e4bc | ORPH
    m68k     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/0c8234c3aacf14fa60173c36f3bb4fba6ca3463b |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/b094fe45e32d84406fcec470bf61a1ed0c0994ca |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/7a61cb4b29d9ce907f065ba4d33435bba515f94b |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/3f87e3a6dd88e152e1ef6d6aeb370eb3bb0ad385 |     
    i686     |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/b7189d3d438cf72695dc9e389921e450e1123dd9 |     
   x86_64    |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/c652b365252f6884008ed8a5951044bac4df5272 |     
  mips64el   |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/b34b127d38b045caedcc9c25a11b3f4b5bb10c60 |     
  mips64el   |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/cd4dc886334cc8dce42991ec75860033b3315a46 |     
   mipsel    |          bullet-3.25           | NOK | https://autobuild.buildroot.org/results/fe40ebfbf049f1591fb045ee5c1ad2d42f8c286e |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/7431537a9b186900269b5b571c0ad075ee14d727 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/a533b81465b34affb59eb233f37a4b268eb53736 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/6754ce927cf48560f466bd16c2c4886d40a0ce25 |     
    i686     |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/747374734f843d85d350f578c6138f1caff4a93b |     
 microblaze  |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/f68a4684d1136b3fd74cb99c69feaaa3dd826b29 |     
    arm      |       compiler-rt-23.1.8       | NOK | https://autobuild.buildroot.org/results/b21dc4163c7882ce4083021b5eaf5b94934b29f2 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/8dd36854d761c94ffe552771dfddb605674f5b2c |     
  mips64el   |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/f0b42d354bf86183c054bfe09adc39ea6430eb17 |     
    arm      |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/ec0f69979dd12e5029ed59ebe0b4a82b63d29cdc |     
  mips64el   |       cutekeyboard-1.7.0       | NOK | https://autobuild.buildroot.org/results/13c69396ba292f0f722e8c02547134ced222bb8e |     
  aarch64    |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/440c2e97906bd59ea39a57a47fca7bb9e226d08d | ORPH
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/942692d31bb83d3dba2e1ec22263d35b106f9231 |     
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/33c0e0701fc5f879faf51cc24799e4b52944c965 |     
   x86_64    |         dtbocfg-0.1.1          | NOK | https://autobuild.buildroot.org/results/f889f354d353cf4087694bbc377494ae9605e204 |     
powerpc64le  |         dtbocfg-0.1.1          | NOK | https://autobuild.buildroot.org/results/a68d377a4cb68a6b99f80f20322ac21e4c312d99 |     
   x86_64    |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/e7e5cb7b5af28d8fcd0665a815a736365d72da3a | ORPH
  mips64el   |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/6bd31639b3a66e75d63bd5cf1d53804fba407bfa | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/79dc725157ad4c9188b622e7116b78fb3e1138fe |     
  riscv64    |          evtest-1.36           | NOK | https://autobuild.buildroot.org/results/6ab219fba1223a961fcf698ddd953d9ae98975a3 | ORPH
    i686     | fs/btrfs/btrfs.mk:55: /home... | NOK | https://autobuild.buildroot.org/results/d033ea1bde1481fa05f32c57157fddf40d32f2ce |     
powerpc64le  | fs/ubifs/ubifs.mk:49: /home... | NOK | https://autobuild.buildroot.org/results/441423e53c7562e36a0eaacad4889a5eefcf304c |     
    arm      |          fwupd-2.1.10          | NOK | https://autobuild.buildroot.org/results/1714ba49c88b9cf9f5a19c7d76753a184c095329 |     
    arm      |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/b89f52553137f09216d76336b8f33c0b52fdb05a | ORPH
  aarch64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/119097cdc41b320d355f8342c192fa53bf3f2835 | ORPH
powerpc64le  |       gstreamer1-1.28.10       | NOK | https://autobuild.buildroot.org/results/1e09618667e4d2f496e5d3633a23d3abcdf2cbcf |     
   x86_64    |       host-binwalk-3.1.0       | NOK | https://autobuild.buildroot.org/results/4672b8738838bf5211cceee96dfc8b61ce13c3a6 |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/ec7bca9a2c094bf4ba6b508e8d0c2f9498c3eb8d |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/4f255bb9950691593bed748092bd3c1c38dabbed |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/1b7988b442bebd699ade235800129f365d5dbab1 |     
    i686     | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/d9cddb24a41e07b48bd68dfc07335449d3c10040 |     
    arm      | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/26e246e61af9fbd06ba8d7e42c530a139a733e52 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/ee79269df5b5166fe81d7817a8eb0c58e63e48d5 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/d9d6e761ca757efebc5dd8f172620a9e0616aad3 |     
loongarch64  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1f5dff82a39d1be03f2f2414f4daff88a630552d |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/6f1a19b8b78b35e3fe1bf28f45c79de5623af7d3 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/957e72769d0cfe957d89b6d2e93f439f31b3a688 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/2bf07abc9526545f53df6d76b536146037b59d8f |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/252fd610e3ab31e72eff92c0f82e1eeb6d46dd4a |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/81b4fc20693f3afa7bd5e38b69288f0d87095701 |     
   x86_64    |   host-ncurses-6.6-20251231    | NOK | https://autobuild.buildroot.org/results/973a3b2427ca5cbd71a6dc19bd4a1be2a69c9d90 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/861a6e13f3527f89841a9bf7f21bbedaf260292e | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/9cadd1bd6c4a1c5952dc1a5e9f278145db1aacea | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/d507af87bb743a1ce0b4ef46a3167f6ade1b8bfd | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/216a9cea83aed5ec13a2ab1b069244bdb8566e0b | ORPH
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/c0c9ea67199a714f28637c933bdde9f044da4c91 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/ac02dc28835ebbc70d9b2bfd35612e47f1ec1269 |     
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/84f3f058767f76d0a84a027eabe151985afe9023 | ORPH
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/1436c65af361c49493996d078c57f0a9c9142850 | ORPH
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/aca00723d05da94990d5377c90be28261efbe326 | ORPH
    i686     | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/b6ec61d7c65234ed34c0664394765baa0130ec2f |     
    i686     | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/a40fc24bdded2bfbcd4e4333e0f0e212f465b112 |     
 aarch64_be  |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/c2f5be583a70129ba0ee815fdeb70df5feff74ba |     
   x86_64    |      libcupsfilters-2.2.1      | NOK | https://autobuild.buildroot.org/results/943fd0f00b8277962eb26c04ea6888197c32d4bc |     
   x86_64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/a487e41e7255aafdef80617d506fd834e56bdcb2 | ORPH
    arm      |        libgcrypt-1.12.5        | NOK | https://autobuild.buildroot.org/results/d712b165553c4ad041d05e18cde88a5b35b5a7ac | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/d2944a3672940075bac2811f0f3e588e193e6b89 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/6fc35e2cd8d64b8ce31cf76e66873d6e0329fe3e |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/b7f0ff9d3fb883a1b0284b0f63ac2d1c70e181bd |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/91ad3b7c995ebfde92b78dda4960e7ed532a2233 |     
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b354805da70f313c89589c4d354249cb76d9e285 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3e4b34d632c49eb962ca7c478347db09f5cbcd48 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/1b770edc147fb4a832cd302eec8491461ba3249a | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/9beaa2d326fb22bcaf94750d828c10ea8c6b833c | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/4a52f0ea98540c59f2d82f9f78b97388e3ee8f1e | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/2f33bb53d68e5927998e004802479f61c111d3aa | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/aadbcc112bdf801b86fb34d7cda074132a8a4771 | ORPH
powerpc64le  |      libmicrohttpd-1.0.11      | NOK | https://autobuild.buildroot.org/results/a4a27ccbc780faee247427b0c6423e18fbc321cc |     
    i686     |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/b6975b5de11e59f218dde941f304c59def45d0fb |     
powerpc64le  |         libqmi-1.38.0          | NOK | https://autobuild.buildroot.org/results/5cdc1473b0fed20b7e2f0762dc6e212e89ab270a |     
    arm      |         libsepol-3.10          | NOK | https://autobuild.buildroot.org/results/1469a52b9407e777045d6b0dfe2470e29dd699d0 |     
  mips64el   |      libsoundtouch-2.4.1       | NOK | https://autobuild.buildroot.org/results/346689bb987b35cc40d64d210fd5480572b65b2f |     
    arm      |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/5b9aa8e2ec430e96f5d3091be26cb1e90d2bd966 | ORPH
    arm      |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/cf96cab221e4109784fd24dcd485d0730d9ee95c | ORPH
powerpc64le  |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/4fe43660027401d4fde87fb81cd0a444d2161b4f | ORPH
  mips64el   |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/c33c5f9e535f7b27379bf128d77da862eb130ab5 |     
    arm      |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/5962105554da52fd34da491693ed8d9631990b99 |     
    i686     |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/84d7bbe88886406348dca476173dbd55337fbde7 | ORPH
   x86_64    |      linux-6.12.114-cip34      | NOK | https://autobuild.buildroot.org/results/9e67708a1cce1cbf2f9f4f2148fa5bb8325d5d67 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/e62991839d1cde47722788f96b580bad3e9952cb | ORPH
microblazeel |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/65508966bb604f7b5c3c2d036bf1be3c38c5084e | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/822c3abe16b914f554ed5dd68ebd644f093ff417 | ORPH
powerpc64le  |          linux-tools           | NOK | https://autobuild.buildroot.org/results/24ee4972e9fe5c4718a725cf2c92a1d2ee503cfa | ORPH
   mipsel    |          ltrace-0.8.1          | NOK | https://autobuild.buildroot.org/results/5551086da973c57e5f50128959cd35178d591ad1 | ORPH
powerpc64le  |      lttng-libust-2.16.0       | NOK | https://autobuild.buildroot.org/results/97b50d8dc160d74b61084c9563809ae63e7f9c11 |     
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/103ee9a0d1179c05cc91cb2e5cb0ca88f9c3a99a |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/a454350d44b275f1f59edbcae3d55d2ef880a362 |     
  mips64el   |    matchbox-keyboard-0.1.1     | NOK | https://autobuild.buildroot.org/results/9fb8f0f50fe7898041f4c3c0e7ff34abc52750dc | ORPH
  aarch64    |       matchbox-lib-1.14        | NOK | https://autobuild.buildroot.org/results/d8e1a381e0ede3fb659c1a62faea858602b3a946 | ORPH
powerpc64le  |            nnn-5.3             | NOK | https://autobuild.buildroot.org/results/4fd315ec99dd5de5f59920790cbe7f5fd866a32b |     
  mips64el   |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/dee0c7fa3219ca77419c47885f1ab4d6a4028f43 |     
  mips64el   |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/f2f28e3ac2c06dad003266c9b7eee5f9d871b1dd |     
   x86_64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/d3884ba72d830378bc04699e1db80924822852a8 |     
    arm      |          oatpp-1.3.1           | NOK | https://autobuild.buildroot.org/results/e96212cd6572945a36684800df9c00981085885b |     
powerpc64le  |         octave-11.1.0          | NOK | https://autobuild.buildroot.org/results/877ffec35711299ba88b4781953479e3db2d7809 |     
    arm      |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/f96516319529a55e540fa518e6419159b35f071f | ORPH
  aarch64    |         opencv4-4.14.0         | NOK | https://autobuild.buildroot.org/results/d79269de5914506c4783364d6ed6cdd3699fc88d |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/d5abb1b2f64fb0ed1e62c353f17575716c5523f3 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/eefab804d1edc07b30468eaed082c06d3c0da117 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/f843edf13bd68a9f090d989f8e9712f76da53747 |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/7755b5db31460c833edcac379db77584a8e3e2dd |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/cdb375b5bfcd1d740a203f28056513795cd3650b |     
    arm      |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/e75ce17ece50c93f80de42be7cebcf22fe5f99ce |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/6f05044b5f9a1f89e92c82c2eb80fc58009dfa43 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/30bd3dac218a7fd2af4882cd1cd6e50ec7478668 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/df3f6263faab6c3b24cfd68816dbee77100707f2 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/22a2f5dc80959d78f6255c9d3468492ecd850ab8 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/a2312797e25691850d6cebb1e27d8cafd57fc0bb |     
    arm      |           php-8.6.1            | NOK | https://autobuild.buildroot.org/results/5552969f349b517268bda9203640d8008a9c093c |     
    i686     |           php-8.6.1            | NOK | https://autobuild.buildroot.org/results/440c9fe5e519023a08e5dd9da2aaae2453cd39eb |     
    i686     |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/de861663e4e5821d952cc8d04c646979e813cabc | ORPH
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/653bc061b813f42f5ed4ccadd430d51e3d7315c5 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/2e304287746c43d92dd28131f83e196957802a16 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/004e99259393e50ff0421089f49362dfc49b494d |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/3ce830a98213f7d8fae67c059ab9720afd2a1cdf |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/2afdd656619239fc882054ab73319f45e5a5c3df |     
  aarch64    | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/95c7f514b0a2a6926691a385f2d3038e5b04ef91 |     
powerpc64le  |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/906041970fb7db46dfc85983be8083bce7ec68a5 |     
  mips64el   |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/c25f0932adaa1a2a8be7ac0761460612c5a51c26 |     
powerpc64le  |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/26a53010bfdb815873a4c453029a0b84ff330e72 |     
powerpc64le  |     python-patch-ng-1.19.1     | NOK | https://autobuild.buildroot.org/results/64725314006165cc2d66bce72de76622f246c3c9 |     
  mips64el   |     python-pure-eval-0.2.4     | NOK | https://autobuild.buildroot.org/results/98608b6a574c609b3cd0b866d83377fd69b3035c |     
    arm      |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/d61123c2408e6018bf62d2bac36b66075d2a5740 |     
  aarch64    |           qwt-6.3.0            | NOK | https://autobuild.buildroot.org/results/7417f7b8d65e6992aa4395d93ab52c6fda75c93b | ORPH
  aarch64    |      refpolicy-2.20250923      | NOK | https://autobuild.buildroot.org/results/0bd01fba2a445374c60e96be36d303e58baca3dc |     
  aarch64    |     riemann-c-client-2.2.2     | NOK | https://autobuild.buildroot.org/results/895eb5afd1b21183e0c6071288acc1e5946104ad | ORPH
   armeb     | rtl8189fs-13bbdbc750bfaa37f... | NOK | https://autobuild.buildroot.org/results/ad5ed1dbce431c8d50f2bd2f2cb89f7948747d58 |     
    arm      | rtl8812au-8ca6981f430493e5e... | NOK | https://autobuild.buildroot.org/results/2d6470384c93fb9c64a69e6dea67ffb22a41dcc1 |     
powerpc64le  | rtl8821au-3eee07cb78dd0bc9a... | NOK | https://autobuild.buildroot.org/results/b7697f8bcae6613f2066c1238032f53d7138c903 |     
  mips64el   |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/343adffe3600ec4c4a4f523ca5793199dd0fac38 | ORPH
    arm      |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/d62ac359aa42ac285400da276449e0817c64f26c | ORPH
    arm      |          seatd-0.9.3           | NOK | https://autobuild.buildroot.org/results/a840f145104cc4ebd79c6de03d6f53b98f44d8fe | ORPH
  aarch64    |          seatd-0.9.3           | NOK | https://autobuild.buildroot.org/results/4426740dcb3b6b30310c22627bc69f4e03219e5f | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/de1c8f850eb904e02918affdfe2a0db511955966 | ORPH
    arm      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/1f3c84ab8fd0a06b9cd0a6f21e23c0bcd3e13638 |     
  mips64el   | uclibc-ng-test-9f3ae35faad8... | NOK | https://autobuild.buildroot.org/results/d89dda4f733b3d66624add7a62d7197bfe0ff7f8 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/d73e58a9e9b447b25938e0b7ca7d7281efb764f1 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/f89f0ee6353fbd64e9ad5cbea7157b00338ef6fa |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/16f70fd6f528dc579589a22c9edde0c7e01fd8bd |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/d110df2f3b319fd90150a0ac89afc926baa22024 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/0bc2a39072a13311956f0a0ab95e8fc1c2372846 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/525e9d7129f1053ad9485ef18c01c4fd970c6008 |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/5d6f3f79f5b44ff87c6722190ae1077cbcc16a38 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/10414cacbb473644a6dab79bc66df5e6bc2fc8eb |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/bc5e72ffa86e3e96f8296486f4f7e416e801e869 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/3fb3a7e37c0e6413c35ffa2ee144d11685b257e2 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d99fe883067a4b9251d095d0b53b0cb0f28b654a |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/08665519423e77748f36b8e184bc4332bfd90c9f |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/215f8f08a8f77c1db2ede6ee19b04f9718d5e0b9 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/feb2a4049ca9af14e01289ff883abc978c696ac6 |     
    i686     |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/a59f0f287a64c381d857217d11c94e2f63d4815a |     
  mips64el   |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/bf83d841aa51f1a6e0b5fd2bb4cd07a34e306e64 | ORPH
  mips64el   |  wireguard-tools-1.0.20260223  | NOK | https://autobuild.buildroot.org/results/e503d63e1d117a04f0767ad872bdc067815d4e8c |     
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/e3a4e7e9a7798981efdb264a76765fd5a1c81c01 | ORPH
powerpc64le  |         zellij-0.46.2          | NOK | https://autobuild.buildroot.org/results/88e694adef8fbbce7f48d35e4a0b878fbd43928d |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

             glibmm2_66-2.66.8 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/37302c092b22cbd42680bdaa9989097ddfc14179 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                       unknown | 2 
               collectd-5.12.0 | 1 
               linux-pam-1.7.2 | 1 
            micropython-1.28.0 | 1 
               tcf-agent-1.8.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |        collectd-5.12.0         | NOK | https://autobuild.buildroot.org/results/c014720ea3d5b477c4ee7c8d27e52a8b0e09824a | ORPH
powerpc64le  |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/6da61cc290ef295c6b9760d7dfd13a5a4701e627 | ORPH
powerpc64le  |       micropython-1.28.0       | NOK | https://autobuild.buildroot.org/results/9a58f21b0322d4acb22398b7a29aa760d82f354b |     
powerpc64le  |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/f912c60fc34cb13071f1235079ec91834af25b77 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/66d0519df6ec7efc8cc2d05e59dbac29d3d0913b |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/0599a7d631a34e3e1e2446847db0dd5165d0ff87 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 4 
                       unknown | 3 
          cryptodev-linux-1.13 | 1 
              dropbear-2026.95 | 1 
         flutter-engine-3.27.1 | 1 
libsvgtiny-ea9d99fc8b231c22... | 1 
                linux-6.12.123 | 1 
                   linux-tools | 1 
                 logsurfer-1.8 | 1 
                  luvi-v2.15.0 | 1 
                  mender-3.5.3 | 1 
                    nodejs-src | 1 
                 openmpi-4.1.5 | 1 
toolchain-external-linaro-a... | 1 
vexpress-firmware-901f81977... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |      cryptodev-linux-1.13      | NOK | https://autobuild.buildroot.org/results/45dfe2bf7d8ec25041ddd0b631d096506f0fd9c9 | ORPH
   s390x     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/82368786b5ee034fce1a962112600ac556511417 |     
  aarch64    |     flutter-engine-3.27.1      | NOK | https://autobuild.buildroot.org/results/af401f8f417b7a1937ac578881e17ef005554f4a |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/a86e6e5bb78bffde81f900dea1298b0bdf1cd9d2 |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/63dcdd41be248ef90dddd0b00e999747ab1557a6 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/43d31a487a410e443159e4440e0f861c6478a20d |     
   arceb     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/a74a360efdd48bc2ba8669b9c0a77142f62ba6c6 |     
powerpc64le  | libsvgtiny-ea9d99fc8b231c22... | NOK | https://autobuild.buildroot.org/results/fb6eed6fb2d275aa8f68be3ff10d472a8a0f686c |     
   x86_64    |         linux-6.12.123         | NOK | https://autobuild.buildroot.org/results/bbbf88e84fa57906d62ec3a3ef86cf826b84ca28 | ORPH
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/ffd233917d89923ecfde8ac7560b3af0cf0b6876 | ORPH
   x86_64    |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/4ad3cbc7e24b9a88e243290695a39d4e6aa05e37 |     
   x86_64    |          luvi-v2.15.0          | NOK | https://autobuild.buildroot.org/results/4856740d7dfee15679688b01fc93aa3f8dc05d1e | ORPH
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/6c7fcc3cbcb8c83468912e5df2af9363f229fa95 | ORPH
    i686     |           nodejs-src           | TIM | https://autobuild.buildroot.org/results/8c4d3e1c2fad4f2ffbcc9eb863513fd2fe029ef2 |     
    i686     |         openmpi-4.1.5          | NOK | https://autobuild.buildroot.org/results/b336f3860f0444c5edaa05c1864b0b2d2f898486 |     
  aarch64    | toolchain-external-linaro-a... | NOK | https://autobuild.buildroot.org/results/15c5e03de5f176a85f961c0033e1901167bae758 |     
   arceb     |            unknown             | NOK | https://autobuild.buildroot.org/results/8949f629ee7a7229b362b57545079095b5604048 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/c30f4c9e16cabf130134260cad6f85ecdcf3e7ed |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/cb7c201b7a2223940a6916bc93963c6268a1c250 |     
  aarch64    | vexpress-firmware-901f81977... | NOK | https://autobuild.buildroot.org/results/3128650a51d8b776aeeadf31a2fabf46ef81b9f4 | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
