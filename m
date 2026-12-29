Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8DE606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 04:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RE/zNAbz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFkzyI58
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53A2E80AC6;
	Tue, 29 Dec 2026 04:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sMEom2QN7mPo; Tue, 29 Dec 2026 04:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 11A0180AAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798518465;
	b=mJQbL3LXYtLhJXGzO2OLsO0mWMQYCY+OerpyTeMZhCoQaIxo6IE31I2UkvcrP1z4i5Jg
	 KiqHmGlqI1uC1KTRj8g6WD6DcgV9ElSFgEahf5xiOhaaWqbbBxQ5SEeoBw+QoMo9287+e
	 GKSCmiWT64uZAmcqeVJN0i+OmT7wIu+C/nimmFgRVMNZKv7huQ/VVeRx5lTrYduCuU+3m
	 aCn4FvjVkV7eAtMmZJnBFZfpuhH+2T13LAhzdM1MOJALSylsygTI+c2yYTBBdyEKE/oLh
	 l/EWMBfAfrQkwyTQ1hchfXUKp6auaefQpBotyUD3BefqC+BRPYnRicqr2CvxtZ31Vzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798518465;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=c7JH1x3MxcDU0JLuzeWoJSHWXh2xUwcXk0DFRQGKQ98=;
	b=auZrdkrrB7oqRwVPeraU86OvKCfTEGLHccCtNjkmtVbBnztzbJSR78LK4FYTfdXjuE8R
	 mcEJH3mmhc3k8wc8C/SmZOSMg19Lr7Kwb5vQzg7ImjHZYFd+SbvLVzUsxx2V2BxURrMd1
	 UCscbYfkGz3w+cBC7g9zE1IaKQl0wFO070ctegka2My1po7up7NAU0NBeCLHrkbZ4WEY+
	 7HsPuSKdN7csqPs9b0dUpE82yLckhyfPK6af1crX6wo4Jx0k6ohLRpqGoGN0ecwPO7oXq
	 n8qrHApkA0S2SceuS7VG1rcaaPyRoQ1aRwgC0MHGO+Ae6Y5htOlCcDufjXmjTSsLSJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFkzyI58;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798518465;
	bh=c7JH1x3MxcDU0JLuzeWoJSHWXh2xUwcXk0DFRQGKQ98=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RE/zNAbz85iJ8p5piMDJrgrhk9LbvYwNFUyHhBSJJ5m5cWruzkUixS9SNZ6GRrv0O
	 R+zSrMh71Kl7/kE2+XJNBl8mcpqMB5QQbj/GpihkcDwhUI1OS+/UAqLJmpjOAzaIIv
	 aGJK+4OZS6XvibW2wiTWK4dtNRTP4wp7/vpOZ0pUecGOamW13ya5lnQXO3DQxArgLq
	 8m4pvRmOISqyuAReBImXEpYO7ahVTbCa0X6xojhrA5K8PJNDYxLzW9Fw6A887Sv+L4
	 r+FjbDHv6mp1mPejSw2+P5IOzef55aihIfDIU7Fvr2qaZ+p+4m3iPIYkyp30BIpTIt
	 0qd7PO9R4gl+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11A0180AAA;
	Tue, 29 Dec 2026 04:27:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 744B83D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 04:27:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5BCB180AAA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 04:27:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BF7lkd1ACZnt for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 04:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D970F80AA9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EFkzyI58
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D970F80AA9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 04:27:41 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so4047878f8f.2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 20:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798518459; x=1799123259; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+UNLyoY8IzN3SoGwdiKgwIrttPMkMwQ/WRQxyvbHCK0=;
 b=EFkzyI58qiEop4wEGCJU1m4AWxB54MSg25PEEyhpvIjP3LSn+B37eJVewlQ4zAFm93
 IBnIpApvH271gL4vXS0/npRrWztYTAJkr7w5fvFuZQf5vD1c9ojdprhxHvT074PUuI0T
 6CGH2zpd+maW8/DszUS63jvnz8hUGoJcbcvf6cfASBx4OnySaksJ/QOhCiz4mZbfFwOH
 SbX/c4EjGona7P9c5tEv48bSLbPOn1gfchSPfwXozNQ/UM/dAzQMKhWWio8K4KSkC5Ut
 Hz4BBufYFUFbwryuwidYm8K8V7q/G6tEHFDczKfRiLQhqtcgeI2qkyDg+BENdjUEfuF9
 iywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798518459; x=1799123259;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+UNLyoY8IzN3SoGwdiKgwIrttPMkMwQ/WRQxyvbHCK0=;
 b=w5GfBIG/cM5kx50ZOL2j94uHIdV0brsGCBjknEfvitsRq7s5+znxmS3953Hg5soUNF
 5hVNcJQzmADJmGl80bYoILUV7/8+AxgxTMnMkX90bvA6bQc1IcknlHRGnVTh9hs4V/Ju
 /tlEVE3Rhm0eE7EpyH6bzjx7ilDgkBD7Yi3p1YW2UseMYjiNbtdydm9q7QYADxgbuvKB
 +y6WktLKbXVjkgfBav4CRM/E+5j8R6m6/d3yPzPUYVQUWb3IL6Apw0A1ink9H6Yz8zvK
 SKkn7GJak0Ed4k/uWhpeCka3ywm77wBt4zXuk/tgYkosibkxm+o2uzUp+VgnR6+2Erm5
 rUvQ==
X-Gm-Message-State: AB4q+uGWFh2pBFKxsddydumaaKpoD2MKIai0q6o5nEM2lZVUyF0xBDhn
 0plSdFWI5S5m6ffSc7T7Vxfr/YuyFS/yvYd7T2xFagB4B2kBtsAQUGw9SMq49Q32
X-Gm-Gg: AZFdTZdz6kegQVgENWadS/B8z8zqszcHGXHF40OVfF1ck2OJG+xzdqsBJFUxBh45RWh
 EFOpT8zRU3OvRRmlQzD8lE8sqf9X37lHGy/rxxspSZRBJ3KAbDk1MVSOzu0tWt2kal6dS2gC0Se
 7t91+orxbw+uJZo9mKEv/qK9QuhpsfsBoMeiDYml7Iuv7ZOq4ErYqvjhVOj3TGOCNqVyGY/Tdon
 HrWj4Hn/Zyf9/lhv5nPhqrZpcsFwDr2QwxXwM5NJEG/uRT5BWDDm2IPqAyV6a0DXKamfZ1cQ194
 zRYaMm+0ER5pC0S/8AxUESOuEoxLvYAkMmt6cqT5kzRVkc4U7nt35pyzhvWFtHuPNhsDrkRXA9a
 fa42vsyHJfaJuINb1SJBAzh0hENolqYv5gCSJCTzTMLnQGUMZWfUCTqrNzajsXUtUTycImsQIHR
 yOZFlSIEaPaqIdl5i5wxodFnrOFb7HpdiKCgsFgEJ+lLcQ0EDSY3+3hmU0jmo5ix/vLZ+8fdTom
 v9xB8aHY7uuNd05uwtitjDGgy8OHQbKxoPe6v5o094B1wkcwHOQzoItAF2gb2B8FWhkRrtCfJgB
 UkiVu0z9dxAgrFNkyfsv6nLs2T5QiJxNizzQe2MITv0334PkAktKkA==
X-Received: by 2002:a05:6000:40dc:b0:4f1:5e3c:7eea with SMTP id
 ffacd0b85a97d-4f15e3c8767mr17728735f8f.51.1798518459104; 
 Mon, 28 Dec 2026 20:27:39 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm67791922f8f.20.2026.12.28.20.27.38
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 20:27:38 -0800 (PST)
Message-ID: <6b3336ba.ca8d5b40.8fd40.bfcc@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Tue, 29 Dec 2026 04:27:38 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-28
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

Autobuild statistics for 2026-12-28
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  | 11  |  0  | 16  |
  2026.08.x  |  7  |  5  |  0  | 12  |
  2026.11.x  |  5  |  6  |  0  | 11  |
    master   | 70  | 197 |  0  | 267 |

Classification of failures by reason for master
-----------------------------------------------

                 libmad-0.16.5 | 16
                       unknown | 15
        python-automat-25.4.16 | 9 
                host-odb-2.4.0 | 8 
              fastfetch-2.73.1 | 6 
host-google-breakpad-f49c2f... | 5 
 ibm-sw-tpm2-rev183-2026-08-26 | 5 
                   perl-5.44.0 | 5 
          python-pycares-5.2.1 | 4 
             dahdi-linux-3.4.0 | 3 
    host-mender-artifact-4.4.2 | 3 
         host-ti-cgt-pru-2.3.3 | 3 
libesmtp-v1.1.0-14-g335ee8d... | 3 
               libglib2-2.90.2 | 3 
             parsec-tool-0.7.0 | 3 
           uboot-tools-2026.07 | 3 
                 xenomai-3.2.5 | 3 
                    cpcd-4.9.1 | 2 
                     crun-1.24 | 2 
              e2fsprogs-1.47.4 | 2 
             fswebcam-20200725 | 2 
                      gdb-16.3 | 2 
             host-libbpf-1.6.2 | 2 
             host-rust-1.100.1 | 2 
     kvm-unit-tests-2026-04-17 | 2 
          libcupsfilters-2.2.1 | 2 
               libnpupnp-6.3.0 | 2 
               linux-pam-1.7.4 | 2 
              ntfs-3g-2026.7.7 | 2 
      passt-2026_07_28.f8df3f1 | 2 
tremor-7c30a66346199f3f0901... | 2 
           virglrenderer-1.3.0 | 2 
                  xxhash-0.8.4 | 2 
                     acl-2.4.0 | 1 
               aircrack-ng-1.7 | 1 
                        chawan | 1 
         cloudflared-2026.10.4 | 1 
            dt-utils-2023.11.0 | 1 
                 dtbocfg-0.1.1 | 1 
                   duma-2.5.21 | 1 
edid-decode-6f117a8f8c0e76e... | 1 
                    efl-1.29.0 | 1 
esp-hosted-e607bcc693034984... | 1 
                  exim-4.100.3 | 1 
                    ffmpeg-9.1 | 1 
firmware-utils-c42a3bc53da8... | 1 
              fluent-bit-5.1.2 | 1 
                   foot-1.28.0 | 1 
fs/squashfs/squashfs.mk:62:... | 1 
                glorytun-0.3.4 | 1 
  gobject-introspection-1.86.0 | 1 
                    grub2-2.16 | 1 
         host-gcc-final-14.4.0 | 1 
       host-gcc-initial-15.3.0 | 1 
            host-mfgtools-0.02 | 1 
         host-sigsum-go-v1.0.0 | 1 
              host-slirp-4.9.1 | 1 
          host-xfsprogs-6.19.0 | 1 
jailhouse-e57d1eff6d55aeed5... | 1 
                 lcdproc-0.5.9 | 1 
                  libbpf-1.6.2 | 1 
            libnetconf2-3.7.10 | 1 
             libopenssl-3.5.10 | 1 
                 libqmi-1.38.0 | 1 
                libressl-4.4.1 | 1 
           libsoundtouch-2.4.1 | 1 
               libunwind-1.8.3 | 1 
                linux-5.10.276 | 1 
        ltp-testsuite-20260930 | 1 
                  ltrace-0.8.1 | 1 
                    lua-ev-1.5 | 1 
              mariadb-10.11.18 | 1 
                 mbedtls-3.6.7 | 1 
                 mesa3d-26.3.3 | 1 
                      mksh-59c | 1 
          modem-manager-1.24.2 | 1 
               mosquitto-2.1.4 | 1 
                netdata-1.37.1 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
             open62541-v1.5.10 | 1 
                opencv4-4.14.0 | 1 
            openjdk-25.0.5.1+2 | 1 
        python-executing-2.3.0 | 1 
python-farama-notifications... | 1 
          python-grpclib-0.4.9 | 1 
          python-pathpy-12.5.0 | 1 
           python-pynacl-1.6.2 | 1 
       python-simplejson-4.3.0 | 1 
             python-uhid-0.0.1 | 1 
                 rtptools-1.22 | 1 
         s6-linux-init-1.1.2.1 | 1 
                    sbctl-0.18 | 1 
       sp-oops-extract-0.0.7-1 | 1 
                  swipl-10.0.2 | 1 
                 systemd-262.2 | 1 
        tensorflow-lite-2.11.0 | 1 
                tinifier-4.1.0 | 1 
            tpm2-pkcs11-1.10.1 | 1 
                 uclibc-1.0.60 | 1 
             util-linux-2.42.4 | 1 
wilink-bt-firmware-43fca73c... | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/4bafea5f01f938fcbd225994b37edcef21b523ca |     
    i686     |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/53e01a6d981feb81d73dc97fb6ef0ce3ee1e3dac |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/7c92d79a6161b4e50eca55c4bc5669a186390444 |     
   x86_64    |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/fc42d6feeb7cd0c59a0a756afc2bda9778704ce4 |     
  mips64el   |           cpcd-4.9.1           | NOK | https://autobuild.buildroot.org/results/46ead985124e1a9895ce321dd0f2f143f59d8adb |     
    i686     |           cpcd-4.9.1           | NOK | https://autobuild.buildroot.org/results/b7e2f76a588ae9ea972fc5576ca1cabff561577e |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/b4eade72a368c3dc4c66596e3c7d8dc6ce0268a4 |     
  mips64el   |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/72086fecbc87b1cc1dafb8701505515c9fceccf4 |     
    i686     |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/6d6c0f30e8483f41515d75074d7e671742618fb8 | ORPH
    i686     |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/e2b84a0bce583485a4d2be3496e8e4a39dd890af | ORPH
  aarch64    |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/e1b21d86be9be79bdcc59ac1ca98c5d104bb18c6 | ORPH
    mips     |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/d7f21dd3e4e8123ada18231100837c3543cea046 |     
  aarch64    |         dtbocfg-0.1.1          | NOK | https://autobuild.buildroot.org/results/a39497b5c0ea17f0a5d921868268eb1f0b84f3aa |     
powerpc64le  |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/94e039d066635106926c3d60826db98495c5549c | ORPH
   x86_64    |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/742201b4f254ce5af9b60b5bb3e467eb0eea63e7 | ORPH
  aarch64    |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/96fc3448243f25f49563fee665cdf45dd5fea30a | ORPH
    hppa     | edid-decode-6f117a8f8c0e76e... | NOK | https://autobuild.buildroot.org/results/ff847266f88b6e70cfcbb73cec3406adf98cb48b | ORPH
  aarch64    |           efl-1.29.0           | NOK | https://autobuild.buildroot.org/results/079d4993ae5afd50264342fb55eec1e77de55d69 |     
  mips64el   | esp-hosted-e607bcc693034984... | NOK | https://autobuild.buildroot.org/results/7e479fed9f18201152702c587900837c76132720 |     
    i686     |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/973d88dcf8da1a74f4064f57580c5eaaaa073d77 |     
  mips64el   |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/b3cea963cb010b79cdd81feda8c56499582f3dee |     
  mips64el   |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/7e33bd3fdf55e8630a87048e885fc01f61cecbc0 |     
   sparc     |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/c0d569eec5d531e7ac1c052b5cf5472ae9ea1d41 |     
    i686     |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/b7130e86c63ee8e506e2531117989c1a0e828bb6 |     
   x86_64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/c2026ce68e6cafee5fc650b36fcfee32fd46700e |     
   x86_64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/1c721c1fa06a5e1c80e13bd3541be4dc6e29fb93 |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/d6175adbde7983693e0869710228612e0c2f065a |     
  mips64el   | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/39c0a02c9f8d6962743937dff6c7056a5ec733aa |     
  aarch64    |        fluent-bit-5.1.2        | NOK | https://autobuild.buildroot.org/results/235971475c7e086d1289bd4cc61579f3d3fba763 |     
    arm      |          foot-1.28.0           | NOK | https://autobuild.buildroot.org/results/a833ece3f80c4d28944cbc26c91f26e5fc8d4e82 | ORPH
powerpc64le  | fs/squashfs/squashfs.mk:62:... | NOK | https://autobuild.buildroot.org/results/9d4fb69c5eea0b811d695ee0ad98461139c32fa8 |     
    arm      |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/14525abb6ea6a2c2de39a3aa59a7d0c0523633f0 |     
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/819c9cf92940cfa4190834b74641adce8601dac7 |     
powerpc64le  |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/87936f2284cc05e116e68665e3708b4586ee4d83 | ORPH
    i686     |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/4398471bb3e7ee72fb9a53e2230258e0c3ac73a7 | ORPH
    arm      |         glorytun-0.3.4         | NOK | https://autobuild.buildroot.org/results/a74b9f2dbf2cb4cff295b6f5e61f79d7e2fc3139 |     
powerpc64le  |  gobject-introspection-1.86.0  | NOK | https://autobuild.buildroot.org/results/8c0e31fa76920f4df1330085a5bda99099c029b6 | ORPH
    arm      |           grub2-2.16           | NOK | https://autobuild.buildroot.org/results/17e9d587fc859cf7f74185a624dc20c27f5b6c40 |     
    arm      |     host-gcc-final-14.4.0      | NOK | https://autobuild.buildroot.org/results/c2b23243eba612f04b1d5226ae1f3ea6147ac144 |     
    arm      |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/149c50848392d5a6cb407e066f56dd94b0110dbf |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/ce51e0634121d420e47308c36bf4190b1b3c86af |     
    arm      | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/7e576ec0c003078ab0f6f65a7220403c23d88813 |     
    i686     | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/4317d0675a908a92089d5bcca8ed02e25db51581 |     
  aarch64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/e6845c25a2c27328286843b9a26c6ed721967fcf |     
  aarch64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/260dbc1ca178e737cfaffcf51f763d1ae8b23fa2 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/37ab6b1d8224be897f21e6bdeeff3b676c182c38 |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1d31663982d332eaad62f42e4c2844a3a0884c6c |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3eda8ac50eb15da4e52d9a0c23baaeef9b61b465 |     
  riscv64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/8035e0f3e7c1d7d5a6cd3e6b8f0fb53906795849 |     
    i686     |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/38cf72d2a8b71b119f1469ab8d2a8f29d6e63ae0 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/b57fe9cc847198a21141b67ae5dc7f26d9c301cd |     
   s390x     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/e654c50db46379fdb0c79b374daf89cfa88d0ad7 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/26ebdd53228d0c80cf42a9f85771214dd333cb12 | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/8303387dd669f14b493a6e9f98c7e4278d3fc82b | ORPH
  sparc64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/71474f008ed8d3d993570acb1748b567e5197f14 | ORPH
 aarch64_be  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/431d672ff2d118a02e13c98add492cb21d84582b | ORPH
    i686     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/423b0fe6a0561fcd8ebcee2635d483c531a2b2a9 | ORPH
    hppa     |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/d47904a18201ee7273071c08558e99dd630bc572 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/2d149db30732ed9fff8112896b29d361f11bafee | ORPH
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/d2dec9cfe5019009ffbe239e6c0a2c0f7f90df4c |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/9878665f08f10919610537eaf60f543b8e9e8ea8 |     
   mipsel    |     host-sigsum-go-v1.0.0      | NOK | https://autobuild.buildroot.org/results/f879527e4f994ba3b8275fe2f8ee9daac443d2b9 |     
   x86_64    |        host-slirp-4.9.1        | NOK | https://autobuild.buildroot.org/results/3a167209963715a3b800ef28a6f77fa0dac41cb2 | ORPH
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/11a25643939a37c2eae1c29251482ce22a3db9a7 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/cae3b321d59c3e09995b9c39424dd93f8e556c5d |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/a954be857eed90d9b1ba57f1e700309f82b7ff57 |     
powerpc64le  |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/6b3d660d30446ded59f7d5fcd2f1ab9b4d06f529 | ORPH
   mips64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/2a750e96d4bbe4d277eea73e98f1f4e3f3103c3d |     
    i686     | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/4fe661da23516f493d15418e1374ebe7afe36a2c |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/ff55c479796dde6815b5bc01e3297240d000f663 |     
  aarch64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/c6e3326e981ea17542f6e942bc222932c4c392e1 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/810b61ec143704fe68fdbe3014309b1d9348c0fc |     
  aarch64    | jailhouse-e57d1eff6d55aeed5... | NOK | https://autobuild.buildroot.org/results/6e67f8739021c8acf5f6c3c35eebd6424a8db4e2 |     
    i686     |   kvm-unit-tests-2026-04-17    | NOK | https://autobuild.buildroot.org/results/60f3e825d46bc6fa20566ded2228c4f80c5f81bd |     
    i686     |   kvm-unit-tests-2026-04-17    | NOK | https://autobuild.buildroot.org/results/c4fe797ffd0bd0f4fdc3613fd1205841eabf95ae |     
  aarch64    |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/e3fe8aea58cc5b6918592d91a0d8e8444fa31a64 | ORPH
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/1c7f4c18c2898159dfd9be901f448efe4bc20c84 |     
 aarch64_be  |      libcupsfilters-2.2.1      | NOK | https://autobuild.buildroot.org/results/d519925686dd329f59fd2491d9fd86667a29939a |     
  mips64el   |      libcupsfilters-2.2.1      | NOK | https://autobuild.buildroot.org/results/b72ce53ec81313055da556ff065c514f67e3c90f |     
    arm      | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/ca543de955b6a1cef5240992ecf10dd37a112df3 | ORPH
powerpc64le  | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/8e23f98d6edb86a3cd694e18788699d0ab496329 | ORPH
   x86_64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/cf28dc33caafc6671987f7fb00b4c6c00c763fe1 | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/5d812d4bef6a6ef3f4f6b042ec4d847e06a53973 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/805362f70ad0173b426c4b4e815cf9ca65fde701 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/98e40932995262bec039c74d15489f8a3a6913b8 |     
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/1db513bb854e8798bcc41811b9e025091b366661 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/15034041009097e2933c419feea67c0bea423432 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/34596eb07a3899844ae0545b9413509143a12545 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b6d9b5f16b5b4d45b58d5f3461eeef5385716e89 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/579f2f4b3f19b86ff3484c028c3c80e3aa50563a | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/9827ab6021f21cdb4241c4071185ebf99bfe21c4 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/1238f84ab6f82f199a6359638152559ad2e15903 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/521ed3f8f18b2296e0e3ca6295f444e9e00c0e52 | ORPH
microblazeel |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b61c90249316c660f0ab159eaf4076c85fbe8ff4 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/2f353507d6a77f444489bf3d2a8bd0d27ed51a8b | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/e97999b5b4cebdc80f7e26b848ce32595230d724 | ORPH
  riscv64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/0e403714a22b5033223ee5edd3324a1070a22490 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/7c0b2baa2bf5fe9c19160393328a12e45ad99ddf | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/7658211fd4912aa63a7756db7b8d45eb4fd3b0ec | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/e7cd6a34857c7493eb6f79f085eb4916719e5db7 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/e84db373f2c3c27d06804433c322f7631be0d785 | ORPH
   mips64    |       libnetconf2-3.7.10       | NOK | https://autobuild.buildroot.org/results/45d2f067cee6f193a9f6d018b842b87e54ce2b0a |     
    i686     |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/2f02d5a80492eea392456d2ad56ab1efc3d63d39 |     
    i686     |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/300bae4b2d8cd70bcd26b5b10b512db3e4d86e74 |     
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/e9648e9410fe53a64de6e9d937994aed12539376 |     
  mips64el   |         libqmi-1.38.0          | NOK | https://autobuild.buildroot.org/results/4e3a85aa16621f28b5109e52bd95465021eda413 |     
    arm      |         libressl-4.4.1         | NOK | https://autobuild.buildroot.org/results/277b3ccd3052c0a0c822e3e21acb9a11df223f5e | ORPH
   x86_64    |      libsoundtouch-2.4.1       | NOK | https://autobuild.buildroot.org/results/6e01ba99c6e2669e4cf07aa6d862e5f0573a1e27 |     
  riscv64    |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/7789dd6377502db44c61211e1b03727cbd6be9cb | ORPH
  powerpc    |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/a92ab4ebaaf7975775afb45f53bc39fde3085b6f | ORPH
microblazeel |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/1089ad3f8d6193b6169cbe14ccc234df71101b02 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/abb4d78e87471172eeda77124c7148d1ab96af47 | ORPH
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/b524d9943f496ef1931d24cafcea1475f3389236 |     
  aarch64    |          ltrace-0.8.1          | NOK | https://autobuild.buildroot.org/results/11688021950a7775f925d565b2f130853b2da35f | ORPH
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/35618320eafd361ab358a24ab903e9dc0aaf5091 |     
  aarch64    |        mariadb-10.11.18        | NOK | https://autobuild.buildroot.org/results/0e06765e63c3da7d439a633f78fef994438e5918 |     
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/da8a65f919bf7309ddc156ea5ad86d0073f1d430 |     
  aarch64    |         mesa3d-26.3.3          | NOK | https://autobuild.buildroot.org/results/f3df81e20a727a47bc4c581ac851276c03eb0f10 |     
  aarch64    |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/3a82cfc2223f28d9b6800c6901e38d92aec6cce0 |     
    arm      |      modem-manager-1.24.2      | NOK | https://autobuild.buildroot.org/results/960538fcedc52c84316f1fb6ab2f95583c7b7a5d |     
   x86_64    |        mosquitto-2.1.4         | NOK | https://autobuild.buildroot.org/results/6555f518f643f984708b8a85ffbff5c2593d0474 |     
  aarch64    |         netdata-1.37.1         | NOK | https://autobuild.buildroot.org/results/5dd0b17f29c89d2ca7ee0b7296a33e8db1cc406f |     
    i686     |        ntfs-3g-2026.7.7        | NOK | https://autobuild.buildroot.org/results/a7c4e8bda77dea6f3c7d8748b8d5ee439b08f573 | ORPH
  mips64el   |        ntfs-3g-2026.7.7        | NOK | https://autobuild.buildroot.org/results/2d2757585c89ae63b7e395581630a2995e6dcbd3 | ORPH
  mips64el   |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/404f1aff444451ca654581321dd6187750f7c410 |     
    arm      |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/5b55009b20ba70fa83c08f597716faafc6e6ed79 | ORPH
  aarch64    |         opencv4-4.14.0         | NOK | https://autobuild.buildroot.org/results/fc63b3f8f0c5bf1690fccf91429bf6691b7fc616 |     
    i686     |       openjdk-25.0.5.1+2       | NOK | https://autobuild.buildroot.org/results/6d69af1be9df06b5662d3a1ae4c097e67a51e3f8 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/a4c013e8d7555b09c0e1cad43d9cf5e63a7d7d91 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/c66e510a8d47b094b6cba4cbf314d70afd69d557 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/4e410a1763657eb419425272ef69edd3ae0d307a |     
 aarch64_be  |    passt-2026_07_28.f8df3f1    | NOK | https://autobuild.buildroot.org/results/5c85f8d4d20685bf2055f552f1adaab0217d855e | ORPH
 aarch64_be  |    passt-2026_07_28.f8df3f1    | NOK | https://autobuild.buildroot.org/results/e90eb59819571a9da9ab16c898eb8d680570f330 | ORPH
  riscv64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/7524d2dff2c97eabfb3b807666766e8481878d4c |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/72eecd762e32cdb19378027436a83c52dcd1ee96 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/2ba5fa16ee6bf21c0884ca5427be9a1f01252ce2 |     
  aarch64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/d90dffbef58cd80dff3f5034d6d6e8b7c7c60261 |     
    or1k     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/93708018e86ef275f99785b9628c848a86c57f52 |     
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/66f59a05e9b01912b510a33d82897cc4fdf6d28a |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/2e2a984301aaef38bf22140b76d31b10bc65c98e |     
  mips64el   |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/8b79e977525b4eb5cbcfdb79ef5dafca180ecabd |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/b4c13e0a010715dad1ed4e41c80ce2d6a59a8f60 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/337ee6e85ec95dc8739d8cba349ae1d175ff9456 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/af82cdb3beeb635b3a1f37387d7997634829cb10 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/1aca648a948d499dc053458ad9493bdae8c132ad |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/5e3758c87718dd9239eef7e090f7489922da4fbb |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/4bfbe5d6ca21c6b0e8b3d91fb08285179295fa66 |     
    i686     |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/8dbb68683caeebe19d70b30c47d1d7616b53ff0a |     
  mips64el   | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/98dd2f51edf7f3bc597bb4782f7ae06000acc928 |     
  mips64el   |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/62c317ab3a660599ae9e883181bdb24ecf49f720 |     
   x86_64    |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/1343ebd34869677a63c074ebe091e7c20005d3fc |     
   x86_64    |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/f5de902f5b14fc6d360cadfcac5778b15e0e2e3a |     
   x86_64    |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/d159ba8a730799a6bd713cdaa2a38cf0b32a3d91 |     
   x86_64    |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/c7aa6d4515974bc5a26297bffb1ca8b50433bc3e |     
powerpc64le  |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/49b8475cb73401a180e41c6fcb25a1a17bfe3ce2 |     
  aarch64    |      python-pynacl-1.6.2       | NOK | https://autobuild.buildroot.org/results/623ae9844224b9a1e275f6a4927672739eea6eac |     
   x86_64    |    python-simplejson-4.3.0     | NOK | https://autobuild.buildroot.org/results/71995e86fe30ff2922b16acbbf5ec9ff77a5dcf6 |     
   x86_64    |       python-uhid-0.0.1        | NOK | https://autobuild.buildroot.org/results/ebf9e74e164d79f1c903842358ce57ea1a558d80 |     
    i686     |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/ab076d2199647d9690bca33383caf9be8d501619 | ORPH
   x86_64    |     s6-linux-init-1.1.2.1      | NOK | https://autobuild.buildroot.org/results/fcd549669feae3090efc8ee808083e7d56baf130 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/7fd96e4b161c3f63c3a6cbc51fbf234d6b4207af | ORPH
    sh4      |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/5ac28f5534289e13ae4a0f36a2f57345dfc3cb94 |     
powerpc64le  |          swipl-10.0.2          | NOK | https://autobuild.buildroot.org/results/e502456e70df26ad8a2e68dfb67ce80163c82760 |     
  aarch64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/afeb4f9e98ab85a9346b65d8152e1fe8056244cb |     
    i686     |     tensorflow-lite-2.11.0     | NOK | https://autobuild.buildroot.org/results/9cdc3c8d82b1f84aaf7456dd0d04a877ea8467ba |     
   x86_64    |         tinifier-4.1.0         | NOK | https://autobuild.buildroot.org/results/502d145dcec61c3350ec7cf4a9191f9ae4072360 |     
  mips64el   |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/2c9b1aa83072503bb0fa6b2ee7fcfc3793cddfcf |     
   x86_64    | tremor-7c30a66346199f3f0901... | NOK | https://autobuild.buildroot.org/results/7afd882f9dc1e64c23a7245fe40fe94ebc423c46 | ORPH
    arm      | tremor-7c30a66346199f3f0901... | NOK | https://autobuild.buildroot.org/results/69f72c3f650ea437eb03897853955504680ca193 | ORPH
    i686     |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/704d916772736cb7c6423ade30a12ad7e7219c6b | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/f827ba1a62a69a3f885cc76788f4adb4be7d0bf0 | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/a94881dcb78c6f97ebf41412cd064e1b93b7a219 | ORPH
    or1k     |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/390a6bf7b70879bc4663a45200d4cd8b1d2bfa33 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/a9c31b2d466eedeceea6bce80d5e4f730449d6f4 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/2e3f4da68d60cc1fed8f6ed6dc1c675ae5087086 |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/96e3afeb8063d74a81002f1a619dfa27e902cd44 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/30ffb9f054291f91f5afb876bcbe57a61ef138df |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/5246ae21d01a7c78fb656fde795cbca3ffa4fd42 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/5efb7f03483d7e96ae0a1c2485569baab18e9300 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/df5073227e28f68cec35bd7f8e12ac66a8c6eaea |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/dcfe3f39c9323bfa5fad6890012393aabe899037 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/77f023ac2271f692aeaa01dd208559554d7125e3 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/005273e41034a3a0ad3e38cf29bd77bff0e40019 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/1d4f893ef8dfe8456918b4f4b3b0b6484a778bd8 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/4c6dd7faab4bfa9cd474e0267093e8fef6760257 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e5d794edda7e2aaa898806e8a9d7407a3237fa7c |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b3ef184d4480fa2358b5af86cdaf7ee7d618c501 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/8ed7b68cc68f835aeefbe152533a44c4c6c225e7 |     
  mips64el   |       util-linux-2.42.4        | NOK | https://autobuild.buildroot.org/results/8777d1576f98442e0497172e65acc9fe3b7d567e |     
    arm      |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/963b90e0642485be34c6418e4d20af2cd19fef97 |     
    i686     |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/b52d735869b01d7ed6c83ec406234359446c7f44 |     
powerpc64le  | wilink-bt-firmware-43fca73c... | NOK | https://autobuild.buildroot.org/results/5852c957b007f2e139c918171c42b87e9da85e57 | ORPH
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/3ff3710002ca4dbec581a6e095ef59e020f3f861 |     
    i686     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/3bc84ba6f17bdd4d482731e477bb31c809ee491c |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/91386d6b52c09ec8aa15f63563ee450af22bfedc |     
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/f6afc6c4111c72004ee612e3d2afe6452c7900b4 | ORPH
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/b17d2e8c852c344866d811237d478c7d2eef2748 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                  chawan-0.5.1 | 1 
              host-rust-1.99.1 | 1 
                  linux-7.3.11 | 1 
               procps-ng-4.0.6 | 1 
                   qemu-11.0.0 | 1 
                       unknown | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
 microblaze  |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/847b5472a49b944c514ad50edbce10a1f9089faa |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/666da3abd22e5a5dd16b4c7fec19477a37a30a5f |     
    i686     |          linux-7.3.11          | NOK | https://autobuild.buildroot.org/results/f2bdf5783fa42fa6f8a252f76828642228c1f63e | ORPH
    arm      |        procps-ng-4.0.6         | NOK | https://autobuild.buildroot.org/results/e0fec47db5bbee2f0df121b5f37b5f3fd05cc099 | ORPH
  aarch64    |          qemu-11.0.0           | NOK | https://autobuild.buildroot.org/results/9536c3eacd0c13ed7bf9a9f25a30cfc8754562cc |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/2e4118b8111496c5ee4edf96ff33cfe98a2db4c6 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

      libabseil-cpp-20260107.1 | 1 
                libglvnd-1.7.0 | 1 
                   perl-5.42.3 | 1 
                       unknown | 1 
               valgrind-3.26.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |    libabseil-cpp-20260107.1    | NOK | https://autobuild.buildroot.org/results/cfaa559b8db208e0b745a26d56bcd0fcae07bce7 |     
  mips64el   |         libglvnd-1.7.0         | NOK | https://autobuild.buildroot.org/results/b9f5e105447bb840554df5b56b12c848e79774bc | ORPH
  mips64el   |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/5ac68670dfd58a395f238000bf0633d9b8e2b3f7 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3d6db47496d09d43733a514023d51ca33e4aadec |     
  mips64el   |        valgrind-3.26.0         | NOK | https://autobuild.buildroot.org/results/808e8b03f018950784ad557e8c1af676cc6d16c8 | ORPH


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              dropbear-2026.95 | 3 
        host-python-lxml-5.3.0 | 1 
                 libgee-0.20.6 | 1 
              libmodbus-3.1.11 | 1 
libsvgtiny-ea9d99fc8b231c22... | 1 
                 logsurfer-1.8 | 1 
                  octave-9.3.0 | 1 
                   perl-5.40.5 | 1 
       riemann-c-client-1.10.5 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/e010b228f22c8bb6599788d106208faaf661dde4 |     
  mips64el   |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/e2b358ca48e7c38434b446d862e6d18fbdd5d0d1 |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/76e253d01794b904b0dd2cdc615dace8e0054ee9 |     
  riscv64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/b414de51b35a9d1b71fe96dd2ed4e9897ac74351 |     
powerpc64le  |         libgee-0.20.6          | NOK | https://autobuild.buildroot.org/results/11b6408c6aca039edc2393f93959349280a13d54 |     
  riscv64    |        libmodbus-3.1.11        | NOK | https://autobuild.buildroot.org/results/db10009cd46ccc5e63f7ab77178add29036acfdb |     
powerpc64le  | libsvgtiny-ea9d99fc8b231c22... | NOK | https://autobuild.buildroot.org/results/7a780f3835987b2d8e23486d07418a959dcd8134 |     
    arm      |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/7e786357cdb3ff2b1b09fba79564c824d7b28139 |     
    i686     |          octave-9.3.0          | NOK | https://autobuild.buildroot.org/results/9695607117fc799a0ca3c6d144aeb08338f0cef9 |     
    arm      |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/defbc034c3be9f1f8ba30fe97620566bd8b80661 |     
    i686     |    riemann-c-client-1.10.5     | NOK | https://autobuild.buildroot.org/results/9d2f763b5e47fc7fb5cc9dcf175308e2b4263a20 | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
