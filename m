Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65946606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 04:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NrPKyPXd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWLcOxOO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34B84605FA;
	Sun, 27 Dec 2026 04:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nGqjKfOlfRTE; Sun, 27 Dec 2026 04:28:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4813605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798345702;
	b=jKrXuaqTVDo+xTixaIlQgVc7pTcXa0pjJqH1W+hGVE9PuvN6Ej1lENPUlE7xUCKg578I
	 xIgD4LKpGXoQValbqBTLHBCCK96vUJrecr+gSS1x26oJhzoLmO5GAVWSHmVkvy3OSWlth
	 5wKf2FQafCuzKdsTreYTVqyups5cQwqgr7gbJUkHZpC9SEXSQ2m//HZTEj43nhg4bgfU4
	 o4QM/2nkK/0Ern006GoLCL6k3P87L6L6tLvyK43MR3xZQ5GCuhbJAYx0bwXZoHJz3XE0M
	 soAMyKdnr6mPmKenKP8MSYfZonTiGgOmMBpsZ96x22gv3C7Je4pSY+L3nnzjhG9+gIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798345702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MQO+Mpq8mBbKIEXahXdPBgHJDPLzbJ7YNDjBeBgtmH0=;
	b=eGI3iC7S6i24NX13WzbomWnn9NA00/3+eALNq65smUu04Q0afgr46dGQbvMUlzsJdNxt
	 c2gx8teJRNunkw8N1VsikuWuz2oVf5n25kYTCuT2ce3epYMA8YLk2VhawwcwtFWC3t5Hz
	 xHuswDLvbeVbN7UViEXgAsL11xYVf9qGRnYsPf5L1slDCGwZfoR8zPWDtGp8f1I8dZqmh
	 S+4DA05FTNKz6a6JyS7jWPo9vtymkhJ0GJD57c129dVUS4qnCF5Za8zpxO4TK91FDO1I1
	 /gLz1ZBMobBKMlTeh5r9xzUtCxmW7Cno+EFSTz12tYntTbmxvgdMSqY8nIop2wsgSVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798345702;
	bh=MQO+Mpq8mBbKIEXahXdPBgHJDPLzbJ7YNDjBeBgtmH0=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NrPKyPXdP+Uj54OaoRSLzLx4JGkjyAFEAL0JC+d4Jv1EpEs9kDBhn6g0lM8yh5CPB
	 VZW5/5/el+oNfhLnSQRHSG3jfqp+xEgHxRz0XRjwqQJ+d4vNNePpCcCoy3YkitQccj
	 cJ5azIXQ9sjzs3Pg9vibFHE0300OVzMEqwDLvQW45vR2Jr5qmpSRHAS2Yh8jtYEnzz
	 qzSnCrOQbsK8JiM8/rTY5KGkgCZzw2DBQlmIS0Ul3VNBX8bfrrnxnhaxoTnIF7pXPp
	 wUZ5m0ZlemLvIS9iIC8eqmAX2ac2559h5HojGZDsaWCCW6TQXSMge5twqh3bMJToQW
	 Js5kLyT9NvF9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4813605E9;
	Sun, 27 Dec 2026 04:28:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F31F1266
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 04:28:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E62F640581
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 04:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2YWaVRDi6hPV for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 04:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 20EEE404A8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tWLcOxOO
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 20EEE404A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 04:28:17 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so2917676f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798345696; x=1798950496; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=26criSeASQuvl7xlYI0Or7yzmo2vmdTcm8B2re18k7Q=;
 b=tWLcOxOO/95D0HvexDBszluuorz8Pdbl22EottMwujTYEG7XrJLOZ8v7mDt6qOAbnU
 KWQCDAulGZ3WmGK6faUcPDnwd4vM067m8mplrUsE6rOc50YXbFUBHzafZpdmHKFgIRpB
 QvmHIRLJFfp/1DXd647lGXx7N8EqSeWNoV66hGLWwsyZIJ5Kaw1G60TNXvIZs4qw+b7b
 +/x+/5bfYWzFFofiYb8Ojl/FkTo71qDFH9bSjxuwKDQRUH0g8Ap4RuxkIJGS1OINQZU3
 cNIIOooKgYCWM0RKAWnPX2qsXLpdlnTAPM/f1gjSjbujxbFGYpHrFDI3pthgY5zl8g34
 h9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798345696; x=1798950496;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=26criSeASQuvl7xlYI0Or7yzmo2vmdTcm8B2re18k7Q=;
 b=lEUwvc1tVq1Y5J1yHmwOh3npGsJ6I77PqJweY83SQ0N2q3yb4dkV3qWigOW60FDUPw
 5NBi21x6jPuCmdxnJd+JhatBrR91Aa4/WOf6WmMZMwis3uGG57iG89CAdEtnp4+PMqSD
 z1GNJcfMLMrzqWi20zQJ7pQQb1ynN4l5Zr6hXN1zIovdTQq2onOwPTnTD6+4giJNAFxL
 V7cQrYkU07efotKmQin3baFls3at/H9AJ3fXzKFHf3UQV4gm689tvJTIWYRuRA4OdCvy
 jwDneJF9urXH2rZcD1Zfk5FEH3hEYRY6oaTVg1R4O5D7F+J20V3MIO1OAt35LQigdzJd
 i/bw==
X-Gm-Message-State: AB4q+uH0JIghIb9J55DWC+k6X4Q4FL7AfeF7wnPomtA+6y0j0vxronri
 zeLelZi7WoGH0D1jHmcFrFQ9p6VBmK/HIVBHpOqAU+dxiMK05pFkmBBcuZX0Lm/p
X-Gm-Gg: AZFdTZeJAqAkwKrX8k59YI3/Z6sy5pBJPqDwrcvraOioN73ec4aEPkPOuCvH+brXZMc
 7IcDjQoorNbA0EGAePeaVWWY2uJJaFCWHFoNFJn9njcfkx18hdKE9bRe0X2w3chbzZqHYNZxlnc
 hHfyJgvcnRt9F5a28n8t68q1ORmYkqGJpFTocElPw465x+KFOJhYTmt1z97zfhk42j7sYGDLJOu
 zpBfokyjUYzTCXxMIDiCLEYl5cltEcBauJE28cYFlaqj+yVk64oUOztVm9JvST8+H14OUfcv1RZ
 hubCSvH/JgFkl27K/yD6iUQWWGqkjFFDF3pMuJivQv0WyQQmxzcYMCDaOQDocx1g7D0TCQaKWLL
 GCeLE/dv91iOpY++c0YkziEwMwabKxt7k9ADemE4scBOMvDerWag7mZtmkV6BqMZRwMCcrRvo7b
 9JqWeegjAQlRWFQ4k+Y7WgPKoNN4RTQeTI3pKKdPIeqlw/2n0HndFYyKXQ05KydINRx5VkJNPIZ
 FMWqebJtd6XUH38XfFDlB8YTFwsoG5vY5v2LczqmQWXjUUHCWytniNF2HyLiaRcRDOnb986h7s3
 zKH8QwpSfld0VVOqSOtPmmQpPBq3NohigfTVBrmHWveCRV1AYza06Q==
X-Received: by 2002:a05:6000:220b:b0:4f1:56d4:b8b3 with SMTP id
 ffacd0b85a97d-4f156d4b93bmr10195847f8f.49.1798345695267; 
 Sat, 26 Dec 2026 20:28:15 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm52796456f8f.40.2026.12.26.20.28.14
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 20:28:14 -0800 (PST)
Message-ID: <6b3093de.8ade34b8.57625.17d7@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sun, 27 Dec 2026 04:28:14 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-26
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

Autobuild statistics for 2026-12-26
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  | 20  |  0  | 27  |
  2026.08.x  |  7  |  3  |  0  | 10  |
  2026.11.x  |  2  |  6  |  0  |  8  |
    master   | 72  | 215 |  0  | 287 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 16
                host-odb-2.4.0 | 9 
        python-automat-25.4.16 | 7 
    host-mender-artifact-4.4.2 | 6 
         host-ti-cgt-pru-2.3.3 | 6 
        python-executing-2.3.0 | 6 
                   perl-5.44.0 | 5 
 qcom-db410c-firmware-1034.2.1 | 5 
 ibm-sw-tpm2-rev183-2026-08-26 | 4 
raw2rgbpnm-f28b903ca63b4c22... | 4 
                  chawan-0.5.2 | 3 
            dt-utils-2023.11.0 | 3 
            host-crudini-0.9.6 | 3 
                 host-gdb-15.2 | 3 
             host-rust-1.100.1 | 3 
          host-xfsprogs-6.19.0 | 3 
                  libbpf-1.6.2 | 3 
               libglib2-2.90.2 | 3 
           libwebsockets-5.1.0 | 3 
                    lua-ev-1.5 | 3 
                  ndisc6-1.0.7 | 3 
             open62541-v1.5.10 | 3 
                 xenomai-3.2.5 | 3 
                     acl-2.4.0 | 2 
               aircrack-ng-1.7 | 2 
esp-hosted-e607bcc693034984... | 2 
             fswebcam-20200725 | 2 
                 haproxy-3.4.9 | 2 
             host-libbpf-1.6.2 | 2 
            host-mfgtools-0.02 | 2 
               linux-pam-1.7.4 | 2 
                   linux-tools | 2 
                 mesa3d-26.3.3 | 2 
           oath-toolkit-2.6.14 | 2 
             parsec-tool-0.7.0 | 2 
                  pdmenu-1.3.6 | 2 
        python-mwclient-0.11.0 | 2 
           sane-backends-1.4.0 | 2 
               trousers-0.3.15 | 2 
                 uclibc-1.0.60 | 2 
             alsa-lib-1.2.16.1 | 1 
               asterisk-24.0.0 | 1 
                   atop-2.13.0 | 1 
             babeltrace2-2.1.2 | 1 
             batman-adv-2025.4 | 1 
                 binutils-2.47 | 1 
                        chawan | 1 
                  chawan-0.5.4 | 1 
         cloudflared-2026.10.4 | 1 
            compiler-rt-23.1.8 | 1 
                    cpcd-4.9.1 | 1 
                    dpdk-26.11 | 1 
              e2fsprogs-1.47.4 | 1 
                 e2tools-0.1.2 | 1 
edid-decode-6f117a8f8c0e76e... | 1 
        edk2-edk2-stable202608 | 1 
                espflash-4.6.0 | 1 
                    eza-0.23.3 | 1 
              fastfetch-2.73.1 | 1 
              fftw-quad-3.3.10 | 1 
fs/btrfs/btrfs.mk:55: /home... | 1 
fs/cpio/cpio.mk:131: /home/... | 1 
fs/ext2/ext2.mk:65: /home/a... | 1 
fs/ext2/ext2.mk:65: /home/a... | 1 
                      gdb-16.3 | 1 
            gdk-pixbuf-2.42.12 | 1 
  gobject-introspection-1.86.0 | 1 
       host-gcc-initial-15.3.0 | 1 
            host-go-src-1.27.5 | 1 
host-google-breakpad-f49c2f... | 1 
          host-mosquitto-2.1.4 | 1 
       host-nodejs-src-22.23.5 | 1 
              lbreakout2-2.6.5 | 1 
         libcamera-apps-1.14.0 | 1 
libcamera-v0.7.2-167-g8fe1f... | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
               libgtk3-3.24.51 | 1 
               libinput-1.31.3 | 1 
                libmbim-1.34.0 | 1 
            libnetconf2-3.7.10 | 1 
               libnpupnp-6.3.0 | 1 
              libseccomp-2.6.1 | 1 
           libsoundtouch-2.4.1 | 1 
                  libva-2.24.1 | 1 
             libxmlsec1-1.3.13 | 1 
                 linux-6.1.196 | 1 
          linux-6.12.114-cip34 | 1 
                 linux-6.6.166 | 1 
                   lmdb-0.9.35 | 1 
        ltp-testsuite-20260930 | 1 
               madplay-0.15.2b | 1 
                      mksh-59c | 1 
               mosquitto-2.1.4 | 1 
               openblas-0.3.34 | 1 
                 openmpi-4.1.8 | 1 
       python-autobahn-26.11.2 | 1 
       python-dicttoxml-1.7.16 | 1 
python-farama-notifications... | 1 
          python-grpclib-0.4.9 | 1 
          python-pathpy-12.5.0 | 1 
          python-pycares-5.2.1 | 1 
             python-uhid-0.0.1 | 1 
                python3-3.15.3 | 1 
                rdma-core-62.0 | 1 
rtl8188eu-3baea5afbb67da607... | 1 
                 rtptools-1.22 | 1 
                    sbctl-0.18 | 1 
                 skopeo-1.25.2 | 1 
       sp-oops-extract-0.0.7-1 | 1 
                 systemd-262.2 | 1 
uclibc-ng-test-132c6134d691... | 1 
        udev-gentoo-scripts-33 | 1 
                  uftrace-0.14 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/d19a96d00230d8b30e77c1d47811639bd05dd1d8 |     
    i686     |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/c9f09fcee4d2cc73a74534d18083ada78f502649 |     
  mips64el   |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/b4bd63fd06d228b5ba33a3b099cb48021c1be10d |     
powerpc64le  |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/baa791c0bd7497e99c90b54f33a3bb8b34da504b |     
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/3999bde5b2c599fdc3d49779cfae5e6b6e1380e0 |     
   x86_64    |        asterisk-24.0.0         | NOK | https://autobuild.buildroot.org/results/24d7a69f4ebff16778ac5e3d2cc90bdbf5e89cf3 |     
    i686     |          atop-2.13.0           | NOK | https://autobuild.buildroot.org/results/0abf9f6ea6ac148a6c8733c3881f48c68a6e6803 |     
  powerpc    |       babeltrace2-2.1.2        | NOK | https://autobuild.buildroot.org/results/51b4f2dc3bf7f6932fc4469c0a3027ca90c126e1 |     
    i686     |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/67ed9040f58ba9ff8f534e922799620da7d682bd |     
  aarch64    |         binutils-2.47          | NOK | https://autobuild.buildroot.org/results/d606154d19001e21b4adb9a90f6cc2db6225f047 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/d1674451e1d327563f4c549917b059695a1d0bd9 |     
powerpc64le  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/773aa5cd1b5871ae27672f0c44bf4edb770045e4 |     
  aarch64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/d053e1e10088f6f34932fc5cd5ca92a13d0c7d9c |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/d0f6e87cb6f4c485df0b89fbdba51218836a10ab |     
  mips64el   |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/f03549d6bc09dd437b89faca8d61f3152426f91d |     
    arm      |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/48f725a14d1405eeee9bf6485ea68ac4544f9113 |     
    arm      |       compiler-rt-23.1.8       | NOK | https://autobuild.buildroot.org/results/5a87710fec5e0e3ae17db4c0c6a7428faafc1e5a |     
   xtensa    |           cpcd-4.9.1           | NOK | https://autobuild.buildroot.org/results/252c33bea86de895fbaa83e2a1b1951df82ac48d |     
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/2b2bb9a10ded8f17804abc72a3a16d30169e2906 |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/a185bb034af70bafd0467e1ed4c7d26a4b59b8bd |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/15a3b0f4ec78be23d5d2231487a8f2e7fa1433ae |     
   x86_64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/277c568b34e6f336ef1959a9089b3506eae9a2a0 |     
    i686     |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/33125208f83639f6769c82e227e0fc023a3182db | ORPH
    arm      |         e2tools-0.1.2          | NOK | https://autobuild.buildroot.org/results/41dd740b87356c8cd763219f1fd0bed6936254d1 | ORPH
   x86_64    | edid-decode-6f117a8f8c0e76e... | NOK | https://autobuild.buildroot.org/results/5631c8bef347bac78a26232de1a59cd3c1d982f8 | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/e807fbf9ccf9b1fe3ad39957f6dcaa9061086f40 |     
  aarch64    | esp-hosted-e607bcc693034984... | NOK | https://autobuild.buildroot.org/results/f59575fba1f2f7c1e09bdecd2e8ac866973567c9 |     
  mips64el   | esp-hosted-e607bcc693034984... | NOK | https://autobuild.buildroot.org/results/6d6054000b0743bcc15b8ff1c22c080e7e78fa6d |     
    i586     |         espflash-4.6.0         | NOK | https://autobuild.buildroot.org/results/b413e703b55e16128ab4731387e940e237318076 |     
   x86_64    |           eza-0.23.3           | NOK | https://autobuild.buildroot.org/results/2d26925ae2186d296b4e84c0a87e3806310f27dd |     
    i686     |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/e49db836b162e08f7f25d193f21286137262c1a2 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/99db5880e933ccd09f2e04e070a4fcd8cd83ac44 | ORPH
   sparc     | fs/btrfs/btrfs.mk:55: /home... | NOK | https://autobuild.buildroot.org/results/1fedd8c69b1f4be71663b51498fcf0be0f054891 |     
  mips64el   | fs/cpio/cpio.mk:131: /home/... | NOK | https://autobuild.buildroot.org/results/187bbcb6bd0d17e83a800143241aa3c5c9cc3603 |     
   x86_64    | fs/ext2/ext2.mk:65: /home/a... | NOK | https://autobuild.buildroot.org/results/77bd001488057bbb214407d9eb279f9acc58736c |     
    arm      | fs/ext2/ext2.mk:65: /home/a... | NOK | https://autobuild.buildroot.org/results/60f81ed5f967bbab0623e0df02f30b9626bec37f |     
  aarch64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/820615714ef8d40233676b2545a297c62dc45c14 |     
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/01789c47ddf81990c4d890ff266b123fe34513e9 |     
    i686     |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/b9e37b99a95ebd97e3b6dd1bb07cdad501eba58b | ORPH
   sh4eb     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/0fe868b50224095fea55da5adc0cfb6f5cd7a43f | ORPH
powerpc64le  |  gobject-introspection-1.86.0  | NOK | https://autobuild.buildroot.org/results/4e09b53fa6a34e9b705d4800fee4cf2a8615729b | ORPH
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/5865d415a4535af1f8932e59d555d3697e5c450b |     
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/256e9dcc0d19fc9f68d8af25ceeb99d1ce509597 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/7b5b61176189217134d1e5577b3f2a07e1f79f2b |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a14a66c137acc7210fdb3565234ba63ec574bc86 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/ed98cbb1adce5fd8fed0c10b7eae201803c02a5c |     
    arm      |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/5b63d5e170881e621369a5485e14ad0ae8be4d3c |     
  mips64el   |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/5dfed62d41dfa3ce6a221f1a4f6e122619ac03a8 | ORPH
  mips64el   |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/8f31611cd48661ebe4662c7ae44d7ed79aa6aa2a | ORPH
  mips64el   |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/60c3fa1dce43fa7452841068f821d61940f48f33 | ORPH
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/285b20fbbfcca8dc0eb0d2347cc2112afbad399d |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/83817659168e2181baed587cf765243f23c6c512 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/936fbfb030d3ddf849e00ec719b7a1ad913dd114 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/17272c9b1b245b38a028cb4ad0040237d5448a02 |     
  riscv64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/47abbe507ef0b620e298286c0e30c0252ac599b4 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/e7c6f45c9e4406ed147fc27dc5dbbd39e78b81ec |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/b3635395a98a5351d3b1ed65b1241606332401e7 |     
   x86_64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/a64bfc30e762a79f19d127b1b31e9064e328d31b |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3b7c7b93b9ce395e7bfcd6fc425d275fd04c6c9c |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/55d725bf849b798d4a0754700553fcae50950c5c |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/1bde95741fa304a210efd3d6005a3d3f50ef9793 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/7ad6d26f76cdc675cc0499c931fd2362f868e683 |     
    i686     |      host-mosquitto-2.1.4      | NOK | https://autobuild.buildroot.org/results/d565b79b59b06d225fec6e0ef460e2909d1ecfc7 |     
  aarch64    |    host-nodejs-src-22.23.5     | NOK | https://autobuild.buildroot.org/results/bd105f83aa1b83771a590510510ac1824b693dfa |     
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/f8cbf26c85c12012e0614bf7765c10208a568ac8 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/563f3e48919dd7684325e9c3f8c7aeb1e511cf37 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/6bbfc2b5fadd67c8482fdf28472759f847ae5620 | ORPH
    i686     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/519d36aac38018d0a0012bc33b3f86ff28fdedfb | ORPH
    i686     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/eceef5897a6b8dd4fa300ab85ace96a5cb253d3d | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/35e8543bd823b751841f9b19b89410fdc59d588c | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/361340c066bb219703fd4becd179698b7993d83c | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/69d205b7afddcba7483eb5ffa146d8ef06d46a0b | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/ecc66cf6a37dc97320df211cdc29ab639cea068f | ORPH
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/b444482293d1f6a9c89c1c8eb23b7b8d04ba9da0 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/d651b023d7bcff3363724291742242d45f7969ce |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/56b8da945f0fa6b2a6574436d215c706ac9898bd |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/97e81c979189ceb91d0813997e0091df9db98736 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/136f3467b9521d7b3d6fe30c8872f7ffc26af13f |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/bd6c8be05703c8e20b8a5720b898b332a29cc282 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/7891ef8ba264b7e5dbfbab227138ccf2579223c3 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/1d6efdd3d81a8ba49ff5a5fbf9394af0bc377e60 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/d3bd87dd9bbeef7425cea2990eed4396dc0fce0e |     
  aarch64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/8f3c7800aba7a9d10c102f4467c72efdcbee2f0b | ORPH
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/ab888a424869491e6e3c9714434a32be3cd08d84 | ORPH
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/ec04ab38ca092f2ee1cf06206c907c89976ae59a | ORPH
    arm      | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/617d6db0e3b5ddd95ad72dc4d804c1cde6a19576 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/7220315125e5cf3fcaa71863f212ed965518963f |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/f1a585b384ea75438347c590e16107a804e31705 |     
   s390x     | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/203d22dfea6a83212c3ea6ae7108b3c4695d9aeb |     
    arm      |        lbreakout2-2.6.5        | NOK | https://autobuild.buildroot.org/results/b1f5fccf62200672b7286051450f667f2adc0ea7 |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/3b775bb571cb77ed8bbb87ad645d7ebfd398be04 |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/ac2cf9d0fb3e6e077ad77aa16751f1635271fd5e |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/52a4113dbecfff7007305d040f22507e1b42f80a |     
powerpc64le  |     libcamera-apps-1.14.0      | NOK | https://autobuild.buildroot.org/results/d4f48b6462217ec1861fd38bfa3682c4ad3c1737 |     
  aarch64    | libcamera-v0.7.2-167-g8fe1f... | NOK | https://autobuild.buildroot.org/results/617dac6c6d445c2659e5e5c7a19c51ffc9a56e83 |     
    i686     | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/99012696f9ef695142300818c3abda5356fb435b | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/4b6ff473f8908dd7e9288080704aa2d794320468 |     
    m68k     |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/1c4e8fa0dcfc4de3c42b8404a9dfc04a6ba4c080 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/e8b7233e4765d3b11bd9d803a56889fa891895af |     
  aarch64    |        libgtk3-3.24.51         | NOK | https://autobuild.buildroot.org/results/31e729309da5ffc75fc98f3ff82b587b57583730 |     
    i686     |        libinput-1.31.3         | NOK | https://autobuild.buildroot.org/results/080d93556a1e170037ba622c056d474c9a4c5d65 | ORPH
   x86_64    |         libmbim-1.34.0         | NOK | https://autobuild.buildroot.org/results/314041f213221bcc8d84f9567b79cdfbe6d81f15 |     
  mips64el   |       libnetconf2-3.7.10       | NOK | https://autobuild.buildroot.org/results/6c45ca0b6e38aa0aa94876aa3b39782bb90134d8 |     
powerpc64le  |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/1fb693af50a7da07ea7a4e970b5dfb9b156ed72a |     
  aarch64    |        libseccomp-2.6.1        | NOK | https://autobuild.buildroot.org/results/c27bebfa0834b51a94808732b0743523ee99dd68 | ORPH
    arm      |      libsoundtouch-2.4.1       | NOK | https://autobuild.buildroot.org/results/2f49253fe84c0d4c06184343ea597186016751e8 |     
  aarch64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/b47792fc5df8c24f0fad080268b628bb1675bc9a |     
  aarch64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/a2fab20d44967a22d5030df4a036760fa4cf8bd1 |     
    arm      |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/169407d18a892e63ae534a3b70a3cfd0114144fb |     
  aarch64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/d6ec3d3b727797d13f9d31739d6a23b7dda5f237 |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/9f6c1c0f2db2bfcd8f70b9d860d4981e09cebece |     
    arm      |         linux-6.1.196          | NOK | https://autobuild.buildroot.org/results/1c09967e8cc69b2ecb8fca95090f21c3b4737a08 | ORPH
    arc      |      linux-6.12.114-cip34      | NOK | https://autobuild.buildroot.org/results/6240c879dc43b420ad617d9c10ce37f200657f98 | ORPH
powerpc64le  |         linux-6.6.166          | NOK | https://autobuild.buildroot.org/results/5127476d79fcefad7659c67221020ac149028fa9 | ORPH
microblazeel |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/9af47d9471d60e1f624faf328f0a22f04967ce84 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/99f8810635db5a200954413960ea2601bae8974e | ORPH
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/2b04f79c7f624b6afb463efa7e9d59152f45a9a3 | ORPH
  aarch64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/bf39a0a2e8842d3ee75ee41cd2a3ae943d9f02f0 | ORPH
   x86_64    |          lmdb-0.9.35           | NOK | https://autobuild.buildroot.org/results/00152ff2082530e5bdb577b9e38d2c2e062cbb04 | ORPH
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/005e98af5fd7bfeb8110dae7b5132f1815d24526 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/e6981df1f341c101d0942e4cb38bdbc196f64fec |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/b11b469ea741efce87f8b471e881a379b43c008f |     
powerpc64le  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/1c50da35050a89b3f4a92f097334869b6c51fe46 |     
   x86_64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/bc3d7ec1d243b37fb545504c407693be7148a0d7 |     
    mips     |         mesa3d-26.3.3          | NOK | https://autobuild.buildroot.org/results/95e955d62e8e41b37f7b4258e7d52a1cfe2ddb9c |     
   x86_64    |         mesa3d-26.3.3          | NOK | https://autobuild.buildroot.org/results/b153512920fc5f729441ae2e8629649f2aee88e1 |     
powerpc64le  |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/5826f1c29dd3b837988558e7ae5a44d1dc4d8c8c |     
  aarch64    |        mosquitto-2.1.4         | NOK | https://autobuild.buildroot.org/results/714bf3c72dd3cf219a772d35975767cd974a62f2 |     
    i686     |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/854c7149d5dfd7eac455f982f213b7f70ee0a0db | ORPH
   x86_64    |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/9f16bde56f7287289b330a8ba7e9f8b845846c3e | ORPH
   x86_64    |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/7259e59061792a3f29e2a767d05f6d1562bb02a3 | ORPH
  mips64el   |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/7a518000fa75d79156174b19b7fb997bc8f95ca2 |     
powerpc64le  |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/cabfefc79df911eb8cb53788297ef0d67266d62a |     
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/fbafdfc9a1f8b36b7c09dc5cc0f2f596be0cfabb | ORPH
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/b746227e6e866c7843a1521273d0ba418aeec2cc | ORPH
  aarch64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/67a505385bc928416ad2dbeb7cfd7dcb7533f4e0 | ORPH
  mips64el   |        openblas-0.3.34         | NOK | https://autobuild.buildroot.org/results/eb64ac45438a44a1cd10e185176c6faee88440da |     
    arm      |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/c5b1753b26998ffb21659d99a919d69b0a13b3a6 |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/c52f48d4fec5395b88adbeba4210d0f50ca6c278 |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/145207b637dc8495d34ab7f33eff82ce66b208ac |     
 powerpc64   |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/6e86e8487d115e4bd2f5f38996f5415fbb2fe85e |     
  mips64el   |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/26b39492923d8a5d801d8edc2143cebb9901ca22 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/d4d6ed61b3bceda273aa454be3cc5405e5bef7b5 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/336e6cd121fc067f31a88efc61b66e4c0d68878e |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/526f96cc31febfac5bed74b734e4a4b236745af6 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/a01226bed0e75ed82827d5a7ed78ac519221cb76 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/34a7135c4fc9f6eea81a5709503c43dac69f7b39 |     
  aarch64    |    python-autobahn-26.11.2     | NOK | https://autobuild.buildroot.org/results/33efb02180c20970616c531d817c91b283985a70 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/8f0e78d75a7f1e06cef7044526bdf5959766237c |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/37a8a70a9bff67c4e75b599a742224cb526fc5b8 |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/f3418ad2d18f2d194e7c77bd57c976662705d57b |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/8d37e7b339dd6e649c2597837fdee3a38e5970c3 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/6f79f8512147896264ccf240bd166ae9436191c1 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/d9a169eb89886a97f7b143618bae174077db96df |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/dbb9dcd3d35a692d5ecf0d8543677aab69852238 |     
   x86_64    |    python-dicttoxml-1.7.16     | NOK | https://autobuild.buildroot.org/results/82ed9f889c3744b45cc5d52e50e34b7decdb1927 |     
  aarch64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/c769dae431d46aff85b1cdcecc365443bd391922 |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/da394d062ddbd875a2f32d9a0d28d79a2cfca3d7 |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/b252c8a675194992fde65c4d41376164fbb2d8c0 |     
    i686     |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/8a0d3da83ab19c138a02c8073715d726842cebf3 |     
powerpc64le  |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/dc42efcb377b62303de7243b66302c6446e701e2 |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/037dacbb03bcc429a16702b987cb96af62d2a446 |     
  mips64el   | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/536053795e3187b3f28d8872f01bc3e4ca0dc367 |     
powerpc64le  |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/b6f94e65a8e76fdd0f0cde106addf32df1cb658d |     
powerpc64le  |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/85af39343cdb124d5fa94b0135b73d4d2c16772f |     
powerpc64le  |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/2029479dece27b12c0690f5cd98adcb0ee4c8f61 |     
  aarch64    |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/efeded64c8ae0760f1ed26ae3f3503b6b12a4444 |     
  mips64el   |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/a25c90215ac7d9c56fb4882fb7f79dbd5b9a786f |     
  aarch64    |       python-uhid-0.0.1        | NOK | https://autobuild.buildroot.org/results/db356a4ecc68684fdff88561638616b18693f1f0 |     
   x86_64    |         python3-3.15.3         | NOK | https://autobuild.buildroot.org/results/8ba2f6551c9daf26a73d312c78fdced5b87d92ae |     
   x86_64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/56b2d4e2b4d3cebc8bfeab20d23b6844111a96df |     
  mips64el   | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/72e25a4bc8a24725861ee10aa8a9255d7cfa2ba4 |     
powerpc64le  | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/75cf2a6dd7a6df45d247df3879adc5658b42fcf1 |     
powerpc64le  | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/9c2c35dcc28e4093fc10dcbdb28da1653660bae8 |     
  aarch64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/35a50ce961be07ad9cf177233f36c650e817b30f |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/b3262f66481756890103b0b43a0b3e0928774b69 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/1b794914cd49fb3ef6cdd89b9cefae2c5e2ae170 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/ab721915f93b4c96090040994dab82c5c32d685b |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/f844cd7bc3d97970baec6f4f5ee785531c7bb2f8 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/a48457cf3bf898cfc2209f21d864ba341df01397 |     
    hppa     | rtl8188eu-3baea5afbb67da607... | NOK | https://autobuild.buildroot.org/results/9a18d9171b95edc1cc90cb15b9dd0616c3252ad6 |     
    arm      |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/5dc99b35fba728ad9aef982055673de53c5a0752 | ORPH
   x86_64    |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/dd2e8293de85920aa18a0a03fb4f7bed72e92240 |     
powerpc64le  |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/4fda9f123d61e0de13eab2b94c6ffd5580db04a0 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/1f04e22398310b1c88d143bb93fc6036a75c0d75 | ORPH
  riscv64    |         skopeo-1.25.2          | NOK | https://autobuild.buildroot.org/results/bdc7a6c9048d697eeec174838efd65cbd90adaf9 |     
loongarch64  |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/90f5464e7a9e675358e0083cda4960ec472b8c1f |     
  aarch64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/36a4536ad2d14bca21f71e0491d86910621be819 |     
  aarch64    |        trousers-0.3.15         | NOK | https://autobuild.buildroot.org/results/91c85b4dbd31cf00513984afb516cf9879e1f6d5 |     
    i686     |        trousers-0.3.15         | NOK | https://autobuild.buildroot.org/results/dc3f8b6c380cce0b52622fa04fefef2b5a70b406 |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/de02c63d6477cdc4ed05b68e093394c03028b3fd |     
    or1k     |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/7d45a5b164f3ceee1c2af34905e1e3bdf5a8f464 |     
    i686     | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/1612ad43869ec32135c44043d530499f49155435 |     
powerpc64le  |     udev-gentoo-scripts-33     | NOK | https://autobuild.buildroot.org/results/bc8613079a6522fa5211895cf2a3b4362ecd9f77 | ORPH
   x86_64    |          uftrace-0.14          | NOK | https://autobuild.buildroot.org/results/214a7a0783109bd81cd7987d3f585182fc96246a | ORPH
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/8ee13112b8c1d0928c79da7cebc54a06bd12999d |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/5432141e94ca0893e5d2021d0fde0a91fce31f12 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/eaea1a415b1685cf89b7aa5a7381758440a466f7 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/7f17a433bc9a8d68b99d4a6b16a12f38a503c85d |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/72270a7e26cb285ad0b7a4f5c194955557b25b0d |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/73fca0b8607571189f0520743069006696fca120 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/57fb49c9879a4db005d61cdce9131d7ed98349c2 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/76cb1ee8f6f4ae5216e11fa057ec639947f67e8f |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/0f76e73fca701694c0e8172d0aa7826868c669ca |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/27e2519e4e3068fe36c4c5015d27e9408ad83ae0 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/30e01fb2ad4bab50670a97451736b8e53ce6b5eb |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/21d60012a3ec4e942e67f5fe075c3bf7614d0e0f |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/d6432af41a799d7446c88d28c74ae834ced9a11d |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/4eb262bed7f1fff9bb707701e3b332b88c7068d4 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/e07bd6abfe161713efc8383cac02882c3a9a7f70 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/15731eb56fdbd2aa9c386d0ae0a3b4c9f7ba64d1 |     
    m68k     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/903e9fffd1774eb5fe85d9b2ea77cc3bfc94d7ce |     
    i686     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/480260a2a526dab14aa7ea02ad9888a6fb9628f6 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/a42b16f2ded48c996c77003d8aadc81a71b38243 |     
    i686     |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/40b6383d72566b984e3a07326d6359836cbb4e2d | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 2 
               domoticz-2026.4 | 1 
               libglib2-2.90.2 | 1 
             open62541-v1.5.10 | 1 
               trousers-0.3.15 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |        domoticz-2026.4         | NOK | https://autobuild.buildroot.org/results/0f20bad6a5395137d67a123cb8ec47d8fa5de290 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/cd005773506d8b9fef11577b78d47ec4a041d92b |     
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/81b6c4fda6123b1d32e2b2d0aac8f958f70ae622 | ORPH
powerpc64le  |        trousers-0.3.15         | NOK | https://autobuild.buildroot.org/results/c915c001a97c554a940da49fba335955124b7aa7 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3b90893427f4af8f4607b9df4194f3d099d195ce |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/34de1e7c07ca80ea7c052a22b20b2f10f2cece92 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                  linux-7.1.13 | 1 
                      tar-1.35 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          linux-7.1.13          | NOK | https://autobuild.buildroot.org/results/7d38966150f69c7de096c19f4e6c845fb686b140 | ORPH
powerpc64le  |            tar-1.35            | NOK | https://autobuild.buildroot.org/results/aaed7bedcbe6337df0709e8ff5651ee79803f630 | ORPH
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/c0fb669919bcc29afa602521de677b59f47e94ef |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 5 
                  brotli-1.1.1 | 1 
                  dpdk-24.11.8 | 1 
              dropbear-2026.95 | 1 
                haproxy-2.6.32 | 1 
            host-skopeo-1.18.0 | 1 
     libphidget-2.1.9.20190409 | 1 
                 logsurfer-1.8 | 1 
                    musl-1.2.6 | 1 
                     nvme-1.12 | 1 
               pcsc-lite-2.1.0 | 1 
procrank_linux-21c30ab4514a... | 1 
                rtorrent-0.9.8 | 1 
        s6-linux-utils-2.6.2.0 | 1 
                       unknown | 1 
                    wipe-2.3.1 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   arceb     |          brotli-1.1.1          | NOK | https://autobuild.buildroot.org/results/5cd35433681283bfa119cf57badfef06df690e5c |     
  aarch64    |          dpdk-24.11.8          | NOK | https://autobuild.buildroot.org/results/fde4201d5b2756f5d1a020b5abce755a66840c74 |     
   x86_64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/db4dce660a6de43d29f7c15fe17a719ac408ead0 |     
    i686     |         haproxy-2.6.32         | NOK | https://autobuild.buildroot.org/results/0836140e3f1538f21e52f64368e272cfdcf4453b |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/4c074424e9ac73135992cfa9f1f061c8cadf3b32 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/a6820a3d8500688ca8bda64ea19eb24660433fbe |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/ec85606f2885e2f4e2303f8599107d713dd4f637 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/3b8e7c2af6bca964f55d7d992fad6d54e722feab |     
    arm      |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/426eace9c0d56a32e75df89baad905eb848802fa |     
powerpc64le  |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/f31b27d30382294021d6f8a1ab81e4bc65a5c7ed |     
   x86_64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/c8e48297126e3432e81da25e69eacc542761b92a |     
   sh4eb     |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/77e2d08a88f479e5d1ffa8edf15144c81a0b926f |     
   x86_64    |           musl-1.2.6           | NOK | https://autobuild.buildroot.org/results/8f83b292def613f5029d5662922111b3b718680c |     
   mipsel    |           nvme-1.12            | NOK | https://autobuild.buildroot.org/results/2e5c66f68c94d87f9dc15ce0ee74894aa50b1d4c |     
   x86_64    |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/32e9f9f29ca6d2b13980d67dfea90ebebca3452e | ORPH
  mips64el   | procrank_linux-21c30ab4514a... | NOK | https://autobuild.buildroot.org/results/07303e16ccd87359239001df38c133bf11ebdb11 |     
  aarch64    |         rtorrent-0.9.8         | NOK | https://autobuild.buildroot.org/results/773d4ecbea393bdb9d83db498598fa047cd7397f | ORPH
   arceb     |     s6-linux-utils-2.6.2.0     | NOK | https://autobuild.buildroot.org/results/68d5db29123a3cbf1f061095055b5d6e12625e51 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/5b96afceafb757266691ca83d424fcfed63edaf5 |     
  mips64el   |           wipe-2.3.1           | NOK | https://autobuild.buildroot.org/results/19cdab300a160f89144f0d33ec61ca5b1026c5ec | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
