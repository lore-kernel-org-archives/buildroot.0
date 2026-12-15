Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF32606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 04:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HPK5gPEh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9P4L3Cy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E911F608C6;
	Tue, 15 Dec 2026 04:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qizB0yd0RkNP; Tue, 15 Dec 2026 04:32:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 332D7605F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797309175;
	b=HAySvcrHuaUkg48VdOSWqY06AsK8hjIzTEdiCSmF9THOYUHu0x/vdYBl7mpZTyGHVAh8
	 91k/za/rrMK4rbjOUz4jWfqocEDZ0REHqwxlD9xlkhsBDxCozVdT3m5FqB13KiqeCAGXW
	 zxjxUtSQNsd7FWFhndFfuSir/Uqvd/cPeqbajI068K+LFM2SOmbei/AbesCp9cFaCHnVQ
	 Jo++U1NQLEWCzm3kwxziXEZqd7pvNQPjU7+kN+IWuxOST8kkDraby/ZXj+pry+rLWY9t5
	 lcGnvgJUzJXpN3SfuLRrvR6WKeARcIjfTWa52CubA8yFaXJbwdrAatjkXB/Q+f7iXlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=feNXgFHyX5VVAfHcgVBwMPx3OEzzvfg1a9I1C3q/wWo=;
	b=ERuE5NoC3XlDZjec2xkAt9Q+3+Xrvi/HGBBU9j4y0OXVfkW3eQCJDgIFeZrSTSVwnMy4
	 WL5Q7pOhpoD/F6BlLZ0dG5JiaIZzB1McIHIJGUPZOiFxZnsCFpVv+BxohhmfwtQ3+JtuG
	 INw69UTJBi8KccCQi4IZdUSSy5g38ZBOyLU5Fhv08sX2pjXU17zbWKnXdbibE1K9IKOBq
	 o2LO6qwkYuJECdCRNMSNHts/moDiw10t5MfwjEi3isuKeuT8KbdgObxna/z57pzmiFtUc
	 9yL6uMpYw+dZjtY9QNVRcEIre+QFYrvw0y1MuCp/SBOcPGSfnAP5PprrOgjJGdxx/4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9P4L3Cy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797309175;
	bh=feNXgFHyX5VVAfHcgVBwMPx3OEzzvfg1a9I1C3q/wWo=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HPK5gPEhPdlGhYuQLA7ov1K+sQM7rNw2dONtbX1AApgPpPpd4Z66SAUYuehA4qeTd
	 oC0DqFIYJrllnCZ2+asAe6oTkUGB5bnMMtao1XD8JlSAyhrH/QYWbfbJ78enJKGxSL
	 cd+q7C/GuxwIrvPoWb7htP8kADkllLKgJQxfpHgN+2l7aWoeMhMjkamkInmWA1fsIS
	 JLzS449XhXsjXM3ETAnnzqaUplzWVBoHj9PyNa8tFCEiRWTA2a43mQ0ugQDyrXX+Jw
	 98RIDCfrqCN1dEC8jJmCdU1WZtJOOp1iH5SWYIS1lwnTATmxpwIO4rS8xN7xRmOcNV
	 Orpz77qY1VrDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 332D7605F7;
	Tue, 15 Dec 2026 04:32:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 51FC125C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 04:32:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 347F9605F7
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 04:32:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fPotrxGcgH8a for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 04:32:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 716BB605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=j9P4L3Cy
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 716BB605EB
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 04:32:49 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so2022345e9.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 20:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309168; x=1797913968; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+E9DKuTVV6he8OJlMsdjTvkpee1mjVHI+pEn4IJJUpw=;
 b=j9P4L3CyXvDpfIgjqgAVp2cCLXRfXrILPI6lpvAczeHgE/27fX6vfNVtfVze4Whavp
 /frlpEgRyoL/N9rIwubGdDBFy4AlM2PGPvYeWjos2DQNFeLfdMdedfNCtWE+/pJ/A7xe
 NECfKASWRZGzPL0+bNh+ldBo7w059tdYdIIsgItvMniHjTF9iZ39K99Q+5VhL13vhvnf
 ys75UMyMqsLEZFpocHcTRdORAtAVzH/CwMj2HdybD6IFEOzjApBf8htcU556bz0qZP6t
 lNIT17QJt/W2rnm2FXQKSMT9ySjyL4y3QuGsYHCmL8oqRjRVWuFdQF0LzlR6qfq4GZKj
 XJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309168; x=1797913968;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+E9DKuTVV6he8OJlMsdjTvkpee1mjVHI+pEn4IJJUpw=;
 b=M5W35WIA+7Jv/4duiu2G5EbqKcecpgoc1oYhwN8Zcgn5zWQ2HBEMhEVm9YSs1RUH1C
 iwyaNn43UQcYvHjpdvM4z9lbNCrOc/tXdCCF8jbIxuUmcsa1Y9fppqgY6aIwrQV1M2Pc
 RYC+iVuCtPrs++/mgbXvLu/o4L7sOmqtF5QUz4qJ9WDaJVkFn2cfsPYFvG7YqQ2pVhkf
 fKyvKxlWKq9OaGTPmDq0BH0AaN/7uJkNYb5jhZHk4RN/MoEctYEgbouzr3ahPIk6wWOw
 80z5LuxJl36wFU/PZtxiYX9en+2IBQ1/FtWMMlisymAg3xNgpYyYne5xVFaj5h9PAmVL
 fmBQ==
X-Gm-Message-State: APuU4Z9W3azBx/dEJTt2HU8NfbdELJZvZdePCiuBEk0XEc/ccPcZhA9s
 NcCvgwi7wsAzW+v9WwC42Gap2X0qqmv0gJlBWuT+Frvk9nIfTY09kTmZOiNDMUzP
X-Gm-Gg: AZFdTZdHX7xbWa0uqV6aYtOovx18Ppbbz0dg5asHV6+XcYw8245egZzn+RaioacHPaB
 Wd8Wxq3ck9inQvrGLZM0OxC+qOfKseiwGGBJ21FnReQqPFeL3kga75JLOMXLNdkXogmYazOkzAd
 D2oQzWfxC/zTlSiDmDN3E2KfN+nYYl83bMutibeVauLh9z9Oo/Xc82AcsWmMeIs1p1fW22BAbSu
 CST8FFYJU1Sv0yeHT4/j1y9ewrE5S99ZUwfuHAE7dBvTrA0NqMFj9P8ov2ZkWsf3g393AbGna6w
 zfms7vyo6qN4+JjudVZUN7+DZ22dNAUG4e4hf6Fm+Xyq9Vu59UQDwTDUwGXavbtRUHknMreaWe3
 UhypHnYLoAZnjuD1bRcatJBO5/etpgkxMRkZyBvlSZayKlze4/duWz9LFAFsr15yQ5VmqX3fjOm
 WdepqwkbAGNjeoq0ULR5x3cyUGRTViOhj6dOikAHrHR3NjKLtr7vVjBDJs6UieoWFPFp8cy34yq
 MeQoOhYI1bKl1yIz5KPHNCbNlOX8VpWBRKoeb33Ha5E9iIhm44F/LxdpDsxaHt18I8sZ6i94jv/
 ldl0lUAl8DILUGy3IT3+VGGHUdqlCLhN
X-Received: by 2002:a05:600d:82d0:b0:4bc:9068:fc57 with SMTP id
 5b1f17b1804b1-4bd8c2eecd7mr12465665e9.14.1797309167654; 
 Mon, 14 Dec 2026 20:32:47 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd853ecdf7sm71820525e9.3.2026.12.14.20.32.46
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:32:47 -0800 (PST)
Message-ID: <6b20c2ef.53c53e85.1453ff.1214@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Tue, 15 Dec 2026 04:32:46 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-14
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

Autobuild statistics for 2026-12-14
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  | 16  |  0  | 21  |
  2026.08.x  |  2  |  8  |  0  | 10  |
  2026.11.x  |  2  |  8  |  0  | 10  |
    master   | 72  | 183 |  0  | 255 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 21
                   perl-5.44.0 | 7 
rtmpdump-6f6bb1353fc84f4cc3... | 7 
                host-tcl-9.0.3 | 6 
                     acl-2.4.0 | 5 
                host-odb-2.4.0 | 5 
                  chawan-0.5.2 | 4 
             host-libbpf-1.6.2 | 4 
               libglib2-2.90.2 | 4 
             fswebcam-20200725 | 3 
            gdk-pixbuf-2.42.12 | 3 
               linux-pam-1.7.4 | 3 
                  ndisc6-1.0.7 | 3 
             parsec-tool-0.7.0 | 3 
raw2rgbpnm-f28b903ca63b4c22... | 3 
                safeclib-3.9.1 | 3 
                  xvisor-0.3.2 | 3 
             dahdi-linux-3.3.0 | 2 
            dt-utils-2023.11.0 | 2 
            host-go-src-1.27.5 | 2 
             host-rust-1.100.1 | 2 
          host-xfsprogs-6.19.0 | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
                libupnpp-1.0.3 | 2 
           libwebsockets-5.1.0 | 2 
             open62541-v1.5.10 | 2 
                openntpd-6.8p1 | 2 
                  pdmenu-1.3.6 | 2 
                rdma-core-62.0 | 2 
        riemann-c-client-2.2.2 | 2 
                    sbctl-0.18 | 2 
           uboot-tools-2026.07 | 2 
uclibc-ng-test-132c6134d691... | 2 
        udev-gentoo-scripts-33 | 2 
           virglrenderer-1.3.0 | 2 
                 xenomai-3.2.5 | 2 
                acpitool-0.5.1 | 1 
               aircrack-ng-1.7 | 1 
am33x-cm3-fb484c5e54f2e31cf... | 1 
                  bcusdk-0.0.5 | 1 
                   bzip2-1.0.8 | 1 
               collectd-5.12.0 | 1 
              containerd-2.3.7 | 1 
                     crun-1.24 | 1 
                 dovecot-2.4.5 | 1 
                    dpdk-26.11 | 1 
              dropbear-2026.95 | 1 
        edk2-edk2-stable202608 | 1 
              erlang-26.2.5.21 | 1 
                    ffmpeg-9.1 | 1 
              fftw-quad-3.3.10 | 1 
firmware-utils-c42a3bc53da8... | 1 
flatbuffers-25.12.19-2026-0... | 1 
fs/btrfs/btrfs.mk:55: /home... | 1 
 glslsandbox-player-2023.04.05 | 1 
               gocryptfs-2.3.2 | 1 
               gst1-imx-0.13.1 | 1 
             gstreamer1-1.28.9 | 1 
                 highway-1.3.0 | 1 
                 host-gdb-15.2 | 1 
host-google-breakpad-f49c2f... | 1 
          host-intltool-0.51.0 | 1 
            host-mfgtools-0.02 | 1 
              host-pahole-1.31 | 1 
         host-ti-cgt-pru-2.3.3 | 1 
      libabseil-cpp-20260817.0 | 1 
             libopenssl-3.5.10 | 1 
                  libva-2.24.1 | 1 
            libxkbcommon-1.9.2 | 1 
                linux-5.10.276 | 1 
                   linux-tools | 1 
                  lldpd-1.0.22 | 1 
                   lmdb-0.9.35 | 1 
                    lpty-1.2.2 | 1 
                   lsof-4.99.7 | 1 
        ltp-testsuite-20260930 | 1 
                    lua-ev-1.5 | 1 
              mariadb-10.11.18 | 1 
          openfpgaloader-1.1.1 | 1 
                 openmpi-4.1.8 | 1 
               pcsc-lite-2.5.2 | 1 
               pulseaudio-17.0 | 1 
        python-pymupdf-1.23.22 | 1 
python-remi-2022.7.27-37-g1... | 1 
          python-tinyrpc-1.1.7 | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
                 rtptools-1.22 | 1 
           sane-backends-1.4.0 | 1 
                 systemd-262.2 | 1 
ulog-0389d243352255f6182326... | 1 
               valgrind-3.27.1 | 1 
wilc-driver-2fe5db970acc0c0... | 1 
                  xxhash-0.8.4 | 1 
                       zip-3.0 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/38111fcae4bc06212a637285cb97ec2937faf644 |     
  mips64el   |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/b87fd4bd14439bdfcceba3fc21bb883aaeb3ccfb |     
    arm      |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/b988efdaec8bda61f34f65e606b9be3e574ea7af |     
powerpc64le  |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/8b45f9784a5124d5ea7de626559299ee2bae76c8 |     
    i686     |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/07ccebcf020aa053b170f168d875a63f066af1d9 |     
powerpc64le  |         acpitool-0.5.1         | NOK | https://autobuild.buildroot.org/results/3c5516e924d1a09e45dc063e9527aad8556e65fc | ORPH
    i686     |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/cb6fc434081c1e9e6cd304ac12e9fd709d112490 |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/9598b26964aefb2e7de120816b0c1c77d1fa73b5 | ORPH
    i686     |          bcusdk-0.0.5          | NOK | https://autobuild.buildroot.org/results/92f65873bc94374bb95b288c9e8d9028a5808627 |     
powerpc64le  |          bzip2-1.0.8           | NOK | https://autobuild.buildroot.org/results/bdaf63809bc056bbf2104eb5e60e8ff951110059 | ORPH
    arm      |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/009254a31320544212e29f2ab1282a5ca79a93e6 |     
 aarch64_be  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/adccc50ade92859448f637113e66fd082d95a812 |     
  aarch64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/6782479543ffd6bbfaca130720763c0211b855d2 |     
 aarch64_be  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/e38780e8f20a60160ee913a876a95fb604f88403 |     
   x86_64    |        collectd-5.12.0         | NOK | https://autobuild.buildroot.org/results/f4462ae794d1bc14709d024a04a7d39a757cbace | ORPH
  riscv64    |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/34a75e501078ef18c96497eea636f5520b8abd3b |     
    arm      |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/84327c956dc14dd9c194a4c75ef2d1940fd94be7 |     
    hppa     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/323fe6026518f10da63a1145e52c38ae8a59d320 | ORPH
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/6ae41f451ba22c95202e1c391143ce87017a4353 | ORPH
powerpc64le  |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/1ad9a66a8edafac03bf021653b0706dc063d6b62 |     
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/ea58f0524604cbd8fcc1ece6bd080324b918c9c0 |     
    i686     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/a3af7462895208dd7782b88738b4149641549d61 |     
    i686     |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/3d705e37bd2faa0879c57a7880ce4df238aa85d0 |     
powerpc64le  |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/bc5667277f074f2947249f8713b0715661bdbcb9 |     
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/004ab64079457203c446d6463ecaefce5073d92a |     
    i686     |        erlang-26.2.5.21        | NOK | https://autobuild.buildroot.org/results/6cef5d55a23b685470ee66b5ff569c513f8909d0 |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/0edbc1f12669fb4c1cbad6a926d8c39a56ef88d5 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/4700be4dd203a3f8427bb96bfb862f1af97be317 | ORPH
  mips64el   | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/0c34b99d323208ebe10425c7495879b59685f8f1 |     
    hppa     | flatbuffers-25.12.19-2026-0... | NOK | https://autobuild.buildroot.org/results/80d43cf2fc40186026054fe6a34b8d934cac961c |     
 powerpc64   | fs/btrfs/btrfs.mk:55: /home... | NOK | https://autobuild.buildroot.org/results/713c46cdf1c2eef45fff90d0a68f83f3d1ec801d |     
    arm      |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/98a58a4a380a699dfd33d4a6f9124fc434f5ee4b |     
   x86_64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/7aca819ab45ba4ff8317fbad3c1bf2c3bacff710 |     
   x86_64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/ea38303c80bad89385aaf24ec1f330b2169f93f4 |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/19069d8e66992aca46bceaa82706138f2fcec17d | ORPH
  aarch64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/c879d8a17f4838a81e17f14b9605f973af04c55f | ORPH
  mips64el   |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/7422f464e5b0c11f90702631dc07eeff94041e9a | ORPH
  aarch64    | glslsandbox-player-2023.04.05  | NOK | https://autobuild.buildroot.org/results/4182b5063904d37633a9e55488bec1453ac642e9 |     
    i686     |        gocryptfs-2.3.2         | NOK | https://autobuild.buildroot.org/results/6eba080dae30ed8b472625ddcb5c974a2cc003b3 |     
    arm      |        gst1-imx-0.13.1         | NOK | https://autobuild.buildroot.org/results/6ccbcb08c88bd39dd9ca50d7ca5c6fd9a55b1301 |     
powerpc64le  |       gstreamer1-1.28.9        | NOK | https://autobuild.buildroot.org/results/bf3492dbf3b7898a186a58984e7a8573931194b1 | ORPH
    arm      |         highway-1.3.0          | NOK | https://autobuild.buildroot.org/results/4ea172b0d4d53ba88c2fca061073502bc8b1e9c4 |     
   mips64    |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/2a2ecbeba185c972897dee234ea6546607d2abe9 | ORPH
    arm      |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/dae8b262508a5c196700d9962eb3d31e07581816 |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/0e64d5d9c40104cff702b7228d4974a329535ed6 |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/948bd7617647640a3fd3bb9cc71adb9344d091e9 |     
    i686     |      host-intltool-0.51.0      | NOK | https://autobuild.buildroot.org/results/91071c4f2cb01cf67bd5b68fd00d6f81227b683d |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/5c703b1b03c76fc6b7e3c28998bd2569dd92ada2 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/62841a226c67d250ceb29a45805bccd519175537 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/8a3b59480f452e19760e68eaab30c096385fcd8d |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/621845f31d053ac33385da9a6931da8366189e1d |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/6207f087a3e3ce6ea15621b4aa7990bbca4f98a3 |     
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/94aa1d2e5513fc1f91283ed914487dfabc594726 | ORPH
 powerpc64   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/dfe66549911142bcb1e399ec2c4695065fe5c467 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/2ad4c8f613be31d9115b2ded9640f39334f5c396 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/ad5a0e7206ea8d8499dbc62b07d5b0104414a14f | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/a4b96b7260f968fb3ee0165d54033736c880087a | ORPH
  mips64el   |        host-pahole-1.31        | NOK | https://autobuild.buildroot.org/results/622d2f1531c1c9960b65e9f467d67aab5e03d8f4 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/feacc0042b64a4da4d5332f048170f5eedcf1dfd |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/98fd6c8061a8676ff6c2a88234f2744fc8350bac |     
  mips64el   |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/f583c9cb094603ebef6bea9280aa6783894464d7 | ORPH
    i686     |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/9bb1bec59c68d67d21d5b157ffa36af3b5272f0e | ORPH
  aarch64    |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/7b5f214359c240607c315bcf1bf60f80b8e2979f | ORPH
powerpc64le  |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/36e8fcf4511fa1797ca9066fcee3d3761faa4dec | ORPH
powerpc64le  |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/39a3600d5f7858809fa9c3d338338008dc0feb96 | ORPH
    i686     |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/e10c63dd6fbca3f7c95d3244cdd02ba08772e726 | ORPH
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/e3feb00499094ee5362c324e4af0a550c4023130 |     
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/2cc5a45a72f0a5d1f7b1bda5e02f4308dcb4927d | ORPH
powerpc64le  |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/0e1ef304d7149cddddc26dde6fe3abd65dc8f609 | ORPH
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/031a60c4920299fabf8aee909210abf14772259d |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/007d6f787ce9da6a3b10bded926768963d5f10e0 |     
   sparc     |    libabseil-cpp-20260817.0    | NOK | https://autobuild.buildroot.org/results/b9f068baef2b159d74cd5b41abaec5ce94fd7ebe |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/c1206521d7ecdcdf8fb8c07eb44fd03f170a5673 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/3e8dd78ba7c3a0aa29ce88511e99f539cce853b8 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/909d187aaf45e635e820fcb6fb0bdbe2354cb911 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/ad358cdff7b7cad5ebe1dc2903ccc974a41e66cb |     
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/536262aa47874c308fcec0f54acf3b7dd1af7851 |     
   x86_64    |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/aa60543b221e0dcb1cb504e6225f0d55d6461008 | ORPH
  mips64el   |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/2a815f5dac1b031479b51ed934af918e878701fc | ORPH
  aarch64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/a65523097712e2e19ba9803ffc9d455c3a96ed04 |     
  aarch64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/45832e5e3b6353fef6528fb3e3a6128aaed03075 |     
 aarch64_be  |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/684361345b6b0109a453e0b5358cbf4023c02e45 |     
    arm      |       libxkbcommon-1.9.2       | NOK | https://autobuild.buildroot.org/results/9b33f57b9f1ebfa222de50d4e5fa671da180ab45 |     
powerpc64le  |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/1af07fc6d8219b3c70b3164c569fc82d3ac60b63 | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/f0ebe448f166690f0687b0f67cff8ffa8b0eb42f | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/3243407a1680fbc755c2b342b4963c1c343a37a5 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/a0e782eb840005efe141b5de6b53c7451d20aa17 | ORPH
   mips64    |          linux-tools           | NOK | https://autobuild.buildroot.org/results/2c6b16ff6b916b78c4f89afe0e796e32a2a2db55 | ORPH
   x86_64    |          lldpd-1.0.22          | NOK | https://autobuild.buildroot.org/results/683b8f75f09dd68551ae33364335c9248f58a76b | ORPH
   x86_64    |          lmdb-0.9.35           | NOK | https://autobuild.buildroot.org/results/7e895e05a170e146ee3baf66ea05f46378be30d6 | ORPH
powerpc64le  |           lpty-1.2.2           | NOK | https://autobuild.buildroot.org/results/feaa3d6f2377a4bd0d06b28293a254b33f00603c |     
powerpc64le  |          lsof-4.99.7           | NOK | https://autobuild.buildroot.org/results/2bc83d69a40d2a3a5dac8ac798b44a43e92e0e56 |     
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/07cdf02b450f0d02418e06f190d993d75e426930 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/f54105ec762442e6dbf6247d2c75aa4cd02fa98a |     
  mips64el   |        mariadb-10.11.18        | NOK | https://autobuild.buildroot.org/results/bede0dd9251952b09f30c17311e07c1548902f32 |     
   x86_64    |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/d5c1b9089a5f0e926429c5397a01c3ca5ccfebfb | ORPH
    arm      |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/a5890323153d9b20ee2b0f3e90d15b5f95598b53 | ORPH
 powerpc64   |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/2c35931ebff02d359a747759e004df4ec2f678dd | ORPH
  aarch64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/cdcd4d288db9c9c184fd062f7e48c5e08b441147 | ORPH
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/5fbe246a26dd6ee5ab46209806793301f57eb9fb | ORPH
  aarch64    |      openfpgaloader-1.1.1      | NOK | https://autobuild.buildroot.org/results/9c799549bbfaf3042a0b7bb134bba76d3a065740 |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/6f727c9f6df5f3cf64bde1c0904c7d3f6a4ce011 |     
    i686     |         openntpd-6.8p1         | NOK | https://autobuild.buildroot.org/results/68e1d7c20c31ad1d3c16f881ccb3dfda79a3a2d5 | ORPH
    or1k     |         openntpd-6.8p1         | NOK | https://autobuild.buildroot.org/results/7608a67238bf038f4c92b3474493824cf4a88704 | ORPH
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/ef515eefa87e88ff37b272b6caf7837596d7832d |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/4268e7b1a739c69c1116204a132fccc7e942d401 |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/423cc7b90b00a35d2dd9cbf1b8e62820ac913e2c |     
powerpc64le  |        pcsc-lite-2.5.2         | NOK | https://autobuild.buildroot.org/results/0a80079bf40ddd2de8cfb6d5bcc052c27978354f | ORPH
   x86_64    |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/a24c823d735a08af086bf8c97c21a42fdee9e194 |     
    arm      |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/5242e15ced3b31fe5597bd0e12fbfe68a044b247 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e47de42070b21cddfc43c1b4c3d1c25d987ec554 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/6c536c4b37ca4479a815c281c0af697796cf1f30 |     
  riscv64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/81ae28462a09af0570be7be2ef3e468d5913b2c9 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e9ea508d959b2e40de8d284c608d63937b36223b |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/4aac33d1dbe2208a838136f32d0006d4d2d2bd63 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/28f1e9563acbdf0c649e9e2938b1c4a75c3c893d |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/d5fde089807638d10f7db76d12b73e98d6b2f434 |     
  aarch64    |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/cf1ee457b68bf0fa57dd488feb74053d57ba3050 | ORPH
powerpc64le  |     python-pymupdf-1.23.22     | NOK | https://autobuild.buildroot.org/results/07c2f8cae962fd35b866e73380fa35cfc1f48ee7 |     
   x86_64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/b19180fa3f122fbc94ff9b2b46bee1e31cad63e4 |     
powerpc64le  |      python-tinyrpc-1.1.7      | NOK | https://autobuild.buildroot.org/results/eff158b820ca588bb9312f1068102d550ece9634 |     
    i686     | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/6ae839d40d75bb43b449f2fcd0fde18ce57fd4f0 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/dd3ef0d3b1fab9e06949ae1e1c29f21a218d3c16 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/fb8a6cb156de0513cc208abbe329b1f576792531 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/aa6121800aac5d4c52ac824e40e2bd1e7b7ef71e |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/ff7054b0c2830c6b4b50c733ea258725bb8da98b |     
    arm      |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/a3bafd91dec305d84e757e4abddeadcf6a0ee5f4 |     
  aarch64    |     riemann-c-client-2.2.2     | NOK | https://autobuild.buildroot.org/results/2dece5c26df6e24f71359b7875fb28ca2d263fe1 | ORPH
powerpc64le  |     riemann-c-client-2.2.2     | NOK | https://autobuild.buildroot.org/results/2ec1f6d4778cc8c044446d8ce9fa70b46891158b | ORPH
    arm      | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/9b9da6b1b411c244ae7bb605ff6036f76d741470 |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/73fef28bdf5f4e2d1d2316927d831ad1ac254d28 |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/bc577ab6d3bd43099079a7c0d3b7a4c1dc973493 |     
    arm      | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/2f5497e72f172e16db4b8864f0a122ab306cf946 |     
  riscv64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/e9418b2a0e824f515a2f720021b35220776721a6 |     
  aarch64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/0e09a59b9a17c2a919b857da2f87712a97bfc82f |     
    arm      | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/55fd25969ddf41386043d0719cd2c58b8b2eaaa7 |     
   x86_64    |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/9a7bb72b61af90fb57271610e1c9beb175429ed3 | ORPH
  mips64el   |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/24371f8b1cc238b181083ac88b2c0f58e9ee9b2f |     
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/a00fcf5e95741f5048972d0c705a3192e2f3eb1b |     
    i686     |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/6cabaeaa4c3ff848cb98c0cd82acc8caf9f9752c |     
  mips64el   |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/448abaa1c12a6d68f3fe190ea87128ab64945b70 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/70a72fd8f25d7ffc00cdbace73ac85f2030445c4 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/d2054083f810c4d34b3210a92cca76fc7cfce032 | ORPH
  aarch64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/9a8509877a0e1b2a363f127b01e65ba3deb27537 |     
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/50ca49b5de35abf12bcc0fa2fb3469a92f1eb5b6 | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/a4cdb2cdfacf01cf3ae6c7f9ff2f237e9b42cf6b | ORPH
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/a11ad9d5110db8f396240d1a9366c7f976c8adc7 |     
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/b76e701e5e4b84e437c10db1b26d5737dd5ceb43 |     
powerpc64le  |     udev-gentoo-scripts-33     | NOK | https://autobuild.buildroot.org/results/16bf5b74086fc913f7d46763b4d995014fc02605 | ORPH
   x86_64    |     udev-gentoo-scripts-33     | NOK | https://autobuild.buildroot.org/results/6ef75f89662531366dcc150fa226d9b71947946d | ORPH
    i686     | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/932b5b9e1e73add1a6d72779bf9c877b95f9d545 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/9df6fa005f5856c28c6e27079c09cdd302dfd7d0 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/c9eacba2ad606ab4a6fdb7684761a5503cc70fae |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/f3e246fc42a52f831e876405b514b44078b5d146 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a81aa2678cd48e6ac95e080262ca57e0eedabdc1 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/483233af83101f9ee1fe9532f47eb2db03f8708b |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/989d6956b029cc04a615f6719c3ee1ac199d7ae7 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/a0aab94ed7fd7d86f2e2d6ace1b858ce7120bda4 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/f20246580e565baf2a47cdfc2711168645bfc8af |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/ab6f58497480bc39e480bba9ad4ac2fc312a4f4b |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/558af4bf83c1c4bb250a6ee61c55db879eb866c0 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/da63a796b8720e8fea4fdabeed462d0a13c96056 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/f6e21e602fe1fc598fe2212756033fe65563acfa |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/b25e0092585bdf26e8a792818fcd819ea84a071b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/000cf46da6a61ccd427ba7db48a90ba284eafdaf |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e67f73ca1cd3d6581178ad9b23a701daa9337556 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/c5c493b759573e70dcb0987c806431a00bfc8cfd |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/8b2602fbf23b6b6abe8a5c41470f5e5020e34253 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/b7888d3b9b6847f8aa2293f21ee63c7d4d40d7de |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d69f61f5edd063d94ed9897f2505cab3feb19e8a |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/7c72e1aaa12de14499937e837f956a7031bab2fc |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/d7f28abf9934a36517f0c2fc04863cc44c0381d0 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/f1e6ffbd9af1ba66c30d1d36e91823b2ca48f058 | ORPH
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/fca848773bea98ee13a3bf76a2f77064366e9bce |     
   x86_64    |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/d1b9e38308b26a640b70323bf454cd98c0c6f7d9 |     
  aarch64    | wilc-driver-2fe5db970acc0c0... | NOK | https://autobuild.buildroot.org/results/3fa6f79b20053cb7a86094b819918ece9bd92a93 |     
powerpc64le  |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/1fb23758e8cdd48dfb51298a162b53c06a90942c |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/8e9fbe79fbe87a40ec39304c0401d8512a5b4c84 |     
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/47651fc2febbb6497397c01f4cc39a1353e4eaba |     
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/3ff22891c2a770669b7be57ef7af15ad82b3fcd7 |     
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/fa3b9b22b4dbe24f60e0a70c2ebcfd3a5c46b8af |     
    arm      |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/1fcb8e718e16e52d8449efc92ced2dd92ae038bb | ORPH
    i686     |            zip-3.0             | NOK | https://autobuild.buildroot.org/results/aaac19c024ca086d15d6aec5fc4b0f96079b9810 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                 glibmm-2.76.0 | 2 
                 dovecot-2.4.5 | 1 
              fftw-quad-3.3.10 | 1 
               harfbuzz-15.0.0 | 1 
                linux-5.10.276 | 1 
           oath-toolkit-2.6.14 | 1 
                opencv4-4.14.0 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/730b6cc8e853d5b84ec5710ef28ac7c81f63dd81 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/4bd74f39ede53799b4a721e8a3bf87c20fc6e765 | ORPH
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/4420f8ff919891b192daaf4ca6c6ed692b1a20b1 |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/331609f8e3611481956b446284da6644cbff6f42 |     
   sh4aeb    |        harfbuzz-15.0.0         | NOK | https://autobuild.buildroot.org/results/08981f9fb41a8464e495c486a4f88138e03ef3d9 |     
   x86_64    |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/f563f4e65bfc99a41d828a2a766a32ba65cfb95e | ORPH
    i686     |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/aefff8be320085a30d4bef4f8419bbc4e4277600 |     
  aarch64    |         opencv4-4.14.0         | NOK | https://autobuild.buildroot.org/results/f805e8c8f0c1d7b232f755ed44613dbff0ff0ee4 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                       unknown | 2 
                    ccid-1.5.2 | 1 
                    emlog-0.70 | 1 
              host-rust-1.97.1 | 1 
          linux-5.10.254-cip72 | 1 
           lttng-libust-2.14.0 | 1 
      passt-2025_06_11.0293c6f | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/8dc8107e99b1acab5ade2e7adc373690c59215ec | ORPH
    i686     |           emlog-0.70           | NOK | https://autobuild.buildroot.org/results/3e3a0835a03025cd5650c05cb1ee5cdc14670091 |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/559f1b2ebea285bdb8957286bb1d570aef3c4832 |     
   x86_64    |      linux-5.10.254-cip72      | NOK | https://autobuild.buildroot.org/results/93b18309912a6ec303937ad67fd4fd149ca00bc9 | ORPH
powerpc64le  |      lttng-libust-2.14.0       | NOK | https://autobuild.buildroot.org/results/01f8501c05786592579e911e662104de7e927d0d |     
    i686     |    passt-2025_06_11.0293c6f    | NOK | https://autobuild.buildroot.org/results/1ef87ff4419094d66deaa150183b48d923331c09 | ORPH
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/744208a87446ffbac4e8f2a3090be0106725923c |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/32c3532fb5acf52e1138f856b79ceccd71e87c8e |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 2 
           oath-toolkit-2.6.12 | 2 
                    ccid-1.5.2 | 1 
          chocolate-doom-3.0.1 | 1 
libuci-f3fc0b76040685829191... | 1 
               libxmlrpc-r3176 | 1 
        ltp-testsuite-20250130 | 1 
            lttng-tools-2.13.8 | 1 
                  mender-3.5.3 | 1 
                  octave-9.3.0 | 1 
package/linux-headers/linux... | 1 
               pulseaudio-17.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
vexpress-firmware-901f81977... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/62d79302f95242e7828d96f387e8aeb4dddef7f1 | ORPH
  mips64el   |      chocolate-doom-3.0.1      | NOK | https://autobuild.buildroot.org/results/4f373d538785071e1e90f478c2c9cfd557c10996 |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/586ecb3d5cdf11b555071b57ae0fb60a5673ebf6 |     
  aarch64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/2cd32260d28e4250e7dcc34b7afc0a09e053f1f9 |     
   arceb     | libuci-f3fc0b76040685829191... | NOK | https://autobuild.buildroot.org/results/58d31707d256f5e0355ae8cdac31b8d2903ca6cd |     
    arm      |        libxmlrpc-r3176         | NOK | https://autobuild.buildroot.org/results/685dbafa67bf188c3ee0a84e9343c54e6be0bc02 |     
  riscv64    |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/cacf6345d026ab4d7780ecd6b7b08eae11fcb826 |     
  mips64el   |       lttng-tools-2.13.8       | NOK | https://autobuild.buildroot.org/results/48f72a15ded8abd7d2de613d0ca00c2dbc634794 |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/b3b93b01e4721a29066c21058ac8c6fd11853afa |     
  mips64el   |      oath-toolkit-2.6.12       | NOK | https://autobuild.buildroot.org/results/c48ed8967be2c654db8990bfe846bb9207fecdc4 |     
powerpc64le  |      oath-toolkit-2.6.12       | NOK | https://autobuild.buildroot.org/results/fee4d87baedcef4ed5931a562dc94637c7742df4 |     
    i686     |          octave-9.3.0          | NOK | https://autobuild.buildroot.org/results/0ac8a897d4b96419808966d333ad0a9d2b96a1cd |     
   arceb     | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/82ea05693f3e08e65664a54e61e3b0ccdf1b31e1 |     
  riscv64    |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/e72578c667b346cf2682bd485578b631c47b02b3 | ORPH
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/02cd000a710fe9dd66663bcb982375fb129ac8d7 |     
  aarch64    | vexpress-firmware-901f81977... | NOK | https://autobuild.buildroot.org/results/376f4fc73004096685fd47cb33d1d796d5276587 | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
